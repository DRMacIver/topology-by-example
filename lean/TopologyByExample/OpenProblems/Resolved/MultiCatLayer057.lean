/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.DiscreteSupportExtension
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Spaces.FreeUltrafilterTopology
import TopologyByExample.Spaces.UltrafilterAttachment
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.NoetherianSemiregular
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SparseTwin016
public import TopologyByExample.Theorems.SparseTwin028
import TopologyByExample.Theorems.SparseTwin047
public import TopologyByExample.Theorems.SparseTwin065
import TopologyByExample.Theorems.SparseTwin068
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.StoneFactors
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch5Theorems
import TopologyByExample.Theorems.UniqueSequentialPaths
import TopologyByExample.Theorems.WeakConvergence

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer057`

DAG-level domain-clustered bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CompactSheets.lean
section _Consolidated_001

/-!
# Countably many compact sheets with common isolated points

For a discrete set D glue countably many copies of βD along D. Each
copy is compact and open. Sequences must eventually stay in a single
sheet if they converge, so they are eventually constant.

In an open refinement of the cover by sheets, the sets assigned to a
given sheet must cover its remainder. Their union therefore contains
all but finitely many points of D. For uncountable D, some point of D
belongs to a refinement set assigned to each sheet. This rules out
countable metacompactness.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.CompactSheets

open FrontierMined

noncomputable section

private structure X (D : Type) where
  proj : Ultrafilter D
  idx : ℕ
  shared : proj ∈ range pure → idx = 0

variable {D : Type}

private theorem ext {x y : X D} (h : x.proj = y.proj) (e : x.idx = y.idx) : x = y := by
  cases x
  cases y
  cases h
  cases e
  rfl

open Classical in
private def chart (n : ℕ) (p : Ultrafilter D) : X D :=
  ⟨p, if p ∈ range pure then 0 else n, fun h ↦ by simp [h]⟩

private def isolated (d : D) : X D := ⟨pure d, 0, fun _ ↦ rfl⟩

private theorem shared (n : ℕ) (d : D) : chart n (pure d) = isolated d :=
  ext rfl ((chart n (pure d)).shared (mem_range_self _))

private theorem recover (x : X D) : chart x.idx x.proj = x := by
  refine ext rfl ?_
  simp only [chart]
  split
  · exact (x.shared ‹_›).symm
  rfl

private theorem inj (n : ℕ) : Function.Injective (chart (D := D) n) :=
  fun _ _ e ↦ congrArg X.proj e

private theorem open_principal (d : D) : IsOpen ({pure d} : Set (Ultrafilter D)) := by
  have he : ({pure d} : Set (Ultrafilter D)) = {u | {d} ∈ u} := by
    ext u
    constructor
    · rintro rfl
      exact Ultrafilter.mem_pure.mpr rfl
    · intro h
      obtain ⟨m, hm, hu⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton _) h
      exact (mem_singleton_iff.mp hm) ▸ hu
  rw [he]
  exact ultrafilter_isOpen_basic _

private instance : TopologicalSpace (X D) where
  IsOpen U := ∀ n : ℕ, IsOpen (chart n ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hu hv n := (hu n).inter (hv n)
  isOpen_sUnion F hf n := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ hf U hu n

private theorem unique {p : Ultrafilter D} (hp : p ∉ range pure)
    {i j : ℕ} (h : chart i p ∈ range (chart j)) : i = j := by
  obtain ⟨q, hq⟩ := h
  obtain rfl : q = p := congrArg X.proj hq
  simpa [chart, hp] using congrArg X.idx hq.symm

private theorem sheet (n : ℕ) : IsOpenEmbedding (chart (D := D) n) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun U hu ↦ hu n) (inj n) ?_
  intro U hu m
  by_cases h : m = n
  · rw [h, preimage_image_eq _ (inj n)]
    exact hu
  apply isOpen_iff_forall_mem_open.mpr
  intro p hp
  have hq : p ∈ range pure := by
    by_contra hn
    exact h (unique hn (image_subset_range _ _ hp))
  obtain ⟨d, rfl⟩ := hq
  exact ⟨_, singleton_subset_iff.mpr hp, open_principal d, rfl⟩

private theorem projection : Continuous (X.proj : X D → Ultrafilter D) :=
  continuous_def.mpr fun _ h _ ↦ h

private instance : SigmaCompactSpace (X D) :=
  ⟨fun n ↦ range (chart n), fun n ↦ isCompact_range (sheet n).continuous,
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.idx, x.proj, recover x⟩⟩

private instance : LocallyCompactSpace (X D) where
  local_compact_nhds x U hu := by
    have h : chart x.idx ⁻¹' U ∈ 𝓝 x.proj :=
      (sheet x.idx).continuous.continuousAt.preimage_mem_nhds (by rwa [recover])
    obtain ⟨K, hk, hs, hc⟩ := local_compact_nhds h
    refine ⟨_, ?_, image_subset_iff.mpr hs, hc.image (sheet x.idx).continuous⟩
    simpa only [recover] using (sheet x.idx).isOpenMap.image_mem_nhds hk

private instance : CoreCompactSpace (X D) := coreCompactSpace_of_locallyCompactSpace

private instance : SequentiallyDiscreteSpace (X D) where
  eventually_eq_of_tendsto u x h := by
    have := extremallyDisconnected_ultrafilter D
    have : SequentiallyDiscreteSpace (Ultrafilter D) :=
      SequentiallyDiscreteSpace.of_extremallyDisconnected
    have ht := (projection.tendsto x).comp h
    filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht,
      h.eventually ((sheet x.idx).isOpen_range.mem_nhds ⟨_, recover x⟩)] with i hi hi'
    obtain ⟨p, hp⟩ := hi'
    rw [← hp]
    change (u i).proj = x.proj at hi
    rw [← hp] at hi
    exact (congrArg (chart x.idx) hi).trans (recover x)

private instance : UniqueSequentialLimitsSpace (X D) :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private instance : TotallyDisconnectedSpace (X D) where
  isTotallyDisconnected_univ S _ hs := by
    intro x hx y hy
    have hp (z : X D) (hz : z ∈ S) : z.proj = x.proj :=
      isTotallyDisconnected_of_totallyDisconnectedSpace _ _ (subset_refl _)
        (hs.image _ projection.continuousOn) (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
    have hu : IsOpen (range (chart (D := D) x.idx)) := (sheet _).isOpen_range
    have hv : IsOpen (⋃ n : ℕ, ⋃ (_ : n ≠ x.idx), range (chart (D := D) n)) :=
      isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ (sheet _).isOpen_range
    have he : x ∈ range (chart x.idx) := ⟨_, recover x⟩
    by_cases e : x.proj ∈ range pure
    · exact ext (hp y hy).symm ((x.shared e).trans (y.shared ((hp y hy).symm ▸ e)).symm)
    by_cases h : y.idx = x.idx
    · exact ext (hp y hy).symm h.symm
    have hy' : y ∈ ⋃ n : ℕ, ⋃ (_ : n ≠ x.idx), range (chart n) :=
      mem_iUnion.mpr ⟨_, mem_iUnion.mpr ⟨h, _, recover y⟩⟩
    have hh : S ⊆ range (chart x.idx) ∪ ⋃ n : ℕ, ⋃ (_ : n ≠ x.idx), range (chart n) := by
      intro z _
      by_cases hz : z.idx = x.idx
      · exact .inl ⟨z.proj, hz ▸ recover z⟩
      exact .inr (mem_iUnion.mpr ⟨_, mem_iUnion.mpr ⟨hz, _, recover z⟩⟩)
    obtain ⟨z, hz, hz₁, hz₂⟩ := hs _ _ hu hv hh ⟨x, hx, he⟩ ⟨y, hy, hy'⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz₂
    obtain ⟨hn, hz'⟩ := mem_iUnion.mp hn
    have hne : z.proj ∉ range pure := by rwa [hp z hz]
    exact (hn ((unique hne (show chart z.idx z.proj ∈ range (chart n) by rwa [recover])).symm.trans
      (unique hne (show chart z.idx z.proj ∈ range (chart x.idx) by rwa [recover])))).elim

private theorem open_isolated (d : D) : IsOpen ({isolated d} : Set (X D)) := by
  simpa only [image_singleton, shared] using (sheet 0).isOpenMap _ (open_principal d)

private theorem shared_dense : DenseRange (isolated : D → X D) := by
  intro x
  rw [mem_closure_iff]
  intro U hu hx
  obtain ⟨d, hd⟩ := denseRange_pure.exists_mem_open (hu x.idx) ⟨_, by
    rw [mem_preimage, recover]; exact hx⟩
  exact ⟨_, by rwa [mem_preimage, shared] at hd, mem_range_self d⟩

private theorem many (p : Ultrafilter D) (i j : ℕ) (U : Set (X D))
    (hu : IsOpen U) (hx : chart i p ∈ U) : chart j p ∈ closure U := by
  apply mem_closure_iff.mpr
  intro V hv hy
  obtain ⟨d, hd, he⟩ := denseRange_pure.exists_mem_open ((hu i).inter (hv j))
    ⟨p, hx, hy⟩
  rw [mem_preimage, shared] at hd he
  exact ⟨_, he, hd⟩

private theorem nonrelative : ¬LocallyRelativelyCompactSpace (X ℕ) := by
  intro h
  let p := DoubleUltrafilter.point
  obtain ⟨U, hu, hp, hk⟩ := h.exists_isOpen_isCompact_closure (chart 0 p)
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover (fun n ↦ range (chart n))
    (fun n ↦ (sheet n).isOpen_range) (fun x _ ↦ mem_iUnion.mpr ⟨x.idx, _, recover x⟩)
  apply (infinite_univ (α := ℕ)) (t.finite_toSet.subset _)
  intro n _
  obtain ⟨m, hm⟩ := mem_iUnion.mp (ht (many p 0 n U hu hp))
  obtain ⟨hmt, hm'⟩ := mem_iUnion.mp hm
  rwa [unique DoubleUltrafilter.point_notMem_range_pure hm']

private theorem not_kc : ¬KCSpace (X ℕ) := by
  intro h
  have hc := h.isClosed_of_isCompact _ (isCompact_range (sheet (D := ℕ) 0).continuous)
  have hg := many DoubleUltrafilter.point 0 1 _ (sheet 0).isOpen_range (mem_range_self _)
  rw [hc.closure_eq] at hg
  exact one_ne_zero (unique DoubleUltrafilter.point_notMem_range_pure hg)

private theorem not_cdh : ¬CountableDenseHomogeneousSpace (X ℕ) := by
  intro h
  let p := DoubleUltrafilter.point
  let x := chart 0 p
  obtain ⟨e, he⟩ := h.out _ (insert x (range isolated)) (countable_range _) shared_dense
    ((countable_range _).insert _) (fun z ↦ closure_mono (subset_insert _ _) (shared_dense z))
  obtain ⟨_, ⟨d, rfl⟩, hd⟩ : x ∈ e '' range isolated := he.symm ▸ mem_insert _ _
  have ho : IsOpen {x} := by simpa [hd] using e.isOpenMap _ (open_isolated d)
  obtain ⟨n, hn⟩ := shared_dense.exists_mem_open ho (singleton_nonempty _)
  exact DoubleUltrafilter.point_notMem_range_pure ⟨n, congrArg X.proj (mem_singleton_iff.mp hn)⟩

private instance : WeightAtMostContinuum (X ℕ) := by
  have := StoneCechNaturals.separableSpace
  obtain ⟨A, ha, hn⟩ :=
    (CompactHausdorff.separable_regular_weightAtMostContinuum (X := Ultrafilter ℕ)).out
  let g (p : ℕ × A) := chart p.1 '' p.2.val
  refine ⟨range g, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ ⟨⟨n, V⟩, rfl⟩
    exact (sheet n).isOpenMap _ (ha.isOpen V.property)
  · intro x U hx hu
    obtain ⟨V, hv, hV, hs⟩ := ha.isOpen_iff.mp (hu x.idx) x.proj
      (show chart x.idx x.proj ∈ U from (recover x).symm ▸ hx)
    exact ⟨_, mem_range_self (f := g) (x.idx, ⟨V, hv⟩), ⟨_, hV, recover x⟩,
      image_subset_iff.mpr hs⟩
  · refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' aleph0_le_continuum hn).trans_eq (mul_eq_self aleph0_le_continuum)

private theorem cofinite_trace (U : Set (X D)) (hu : IsOpen U) (n : ℕ)
    (h : ∀ p, p ∉ range pure → chart n p ∈ U) : {d | isolated d ∉ U}.Finite := by
  let V := (chart n ⁻¹' U)ᶜ
  have hV : IsCompact V := (hu n).isClosed_compl.isCompact
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have he : (pure : D → Ultrafilter D) '' {d | isolated d ∉ U} = V := by
    ext p
    constructor
    · rintro ⟨d, hd, rfl⟩
      change chart n (pure d) ∉ U
      rwa [shared]
    · intro hp
      obtain ⟨d, rfl⟩ := by_contra fun hn ↦ hp (h p hn)
      exact ⟨d, fun hd ↦ hp (by rwa [mem_preimage, shared]), rfl⟩
  rw [← he] at hV
  exact ((isDenseEmbedding_pure (α := D)).isEmbedding.isCompact_iff.mpr hV).finite_of_discrete

private theorem not_meta [Uncountable D] : ¬CountablyMetacompactSpace (X D) := by
  intro h
  let F (n : ℕ) := range (chart (D := D) n)
  have hc : ⋃₀ range F = univ := eq_univ_of_forall fun x ↦
    ⟨_, mem_range_self x.idx, _, recover x⟩
  obtain ⟨V, hv, hcov, hfin, href⟩ := h.pointFinite_refinement _ (countable_range F)
    (by rintro _ ⟨n, rfl⟩; exact (sheet n).isOpen_range) hc
  have hw (v : V) : ∃ n, v.val ⊆ F n := by
    obtain ⟨_, ⟨n, rfl⟩, he⟩ := href v.val v.property
    exact ⟨n, he⟩
  choose k hk using hw
  let U (n : ℕ) := ⋃ v : V, ⋃ (_ : k v = n), v.val
  have hu (n) : IsOpen (U n) :=
    isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ hv _ v.property
  have ht (n) : {d | isolated d ∉ U n}.Finite := by
    apply cofinite_trace _ (hu n) n
    intro p hp
    obtain ⟨W, hW, hw⟩ := (show chart n p ∈ ⋃₀ V by rw [hcov]; trivial)
    let v : V := ⟨W, hW⟩
    exact mem_iUnion.mpr ⟨v, mem_iUnion.mpr ⟨(unique hp (hk v hw)).symm, hw⟩⟩
  have ht' := countable_iUnion fun n ↦ (ht n).countable
  apply (not_countable_univ (α := D)) (ht'.mono _)
  intro d _
  by_contra hn
  apply (infinite_univ (α := ℕ)) (((hfin (isolated d)).image k).subset _)
  intro n _
  have hd : isolated d ∈ U n := by
    by_contra he
    exact hn (mem_iUnion.mpr ⟨n, he⟩)
  obtain ⟨v, hv⟩ := mem_iUnion.mp hd
  obtain ⟨he, hx⟩ := mem_iUnion.mp hv
  exact ⟨v, hx, he⟩

private theorem not_para : ¬CountablyParacompactSpace (X ℝ) :=
  fun _ ↦ not_meta (D := ℝ) inferInstance

end

public section

/-- TBE-OP-7553. Sequentially discrete, σ-locally compact, not countably metacompact. -/
theorem op7553 : Curated100Frontier7553 :=
  ⟨X ℝ, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_meta⟩

/-- TBE-OP-8070. Σ-compact, totally path disconnected, not countably metacompact. -/
theorem op8070 : Curated100Frontier8070 :=
  ⟨X ℝ, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-8071. Σ-locally compact, totally disconnected, not countably metacompact. -/
theorem op8071 : Curated100Frontier8071 :=
  ⟨X ℝ, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_meta⟩

/-- TBE-OP-8072. Σ-locally compact, unique sequential limits, not countably paracompact. -/
theorem op8072 : Curated100Frontier8072 :=
  ⟨X ℝ, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_para⟩

/-- TBE-OP-8275. Sequentially discrete, σ-compact, not countably metacompact. -/
theorem op8275 : Curated100Frontier8275 :=
  ⟨X ℝ, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-8453. Locally compact, sequentially discrete, not countably metacompact. -/
theorem op8453 : Curated100Frontier8453 :=
  ⟨X ℝ, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-8483. Σ-locally compact, unique sequential limits, not countably metacompact. -/
theorem op8483 : Curated100Frontier8483 :=
  ⟨X ℝ, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_meta⟩

/-- TBE-OP-8494. Σ-compact, totally disconnected, not countably metacompact. -/
theorem op8494 : Curated100Frontier8494 :=
  ⟨X ℝ, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-8495. Σ-locally compact, totally path disconnected, not countably metacompact. -/
theorem op8495 : Curated100Frontier8495 :=
  ⟨X ℝ, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_meta⟩

/-- TBE-OP-8673. Σ-compact, unique sequential limits, not countably metacompact. -/
theorem op8673 : Curated100Frontier8673 :=
  ⟨X ℝ, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-8696. Sequentially discrete, σ-locally compact, not countably paracompact. -/
theorem op8696 : Curated100Frontier8696 :=
  ⟨X ℝ, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_para⟩

/-- TBE-OP-8891. Sequentially discrete, weakly locally compact, not countably paracompact. -/
theorem op8891 : Curated100Frontier8891 :=
  ⟨X ℝ, inferInstance, inferInstance, inferInstance, not_para⟩

/-- TBE-OP-9093. Sequentially discrete, weight at most the continuum, not KC square. -/
theorem op9093 : Curated100Frontier9093 :=
  ⟨X ℕ, inferInstance, inferInstance, inferInstance, fun _ ↦ not_kc kcSpace_of_kcSquare⟩

/-- TBE-OP-9139. Sequentially discrete, weight at most the continuum, not KC. -/
theorem op9139 : Curated100Frontier9139 :=
  ⟨X ℕ, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9156. Locally compact, sequentially discrete, not locally relatively compact. -/
theorem op9156 : Curated100Frontier9156 :=
  ⟨X ℕ, inferInstance, inferInstance, inferInstance, nonrelative⟩

/-- TBE-OP-9197. Sequentially discrete, weakly locally compact, not countably metacompact. -/
theorem op9197 : Curated100Frontier9197 :=
  ⟨X ℝ, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-9736. Sequentially discrete, σ-locally compact, not locally relatively compact. -/
theorem op9736 : Curated100Frontier9736 :=
  ⟨X ℕ, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, nonrelative⟩

/-- TBE-OP-9746. Sequentially discrete, weakly locally compact, not locally relatively compact. -/
theorem op9746 : Curated100Frontier9746 :=
  ⟨X ℕ, inferInstance, inferInstance, inferInstance, nonrelative⟩

/-- TBE-OP-9960. Locally compact, sequentially discrete, not countably paracompact. -/
theorem op9960 : Curated100Frontier9960 :=
  ⟨X ℝ, inferInstance, inferInstance, inferInstance, not_para⟩

/-- TBE-OP-9974. Core compact, unique sequential limits, not locally relatively compact. -/
theorem op9974 : Curated100Frontier9974 :=
  ⟨X ℕ, inferInstance, inferInstance, inferInstance, nonrelative⟩

/-- TBE-OP-10083. Core compact, sequentially discrete, not locally relatively compact. -/
theorem op10083 : Curated100Frontier10083 :=
  ⟨X ℕ, inferInstance, inferInstance, inferInstance, nonrelative⟩

/-- TBE-OP-10310. Core compact, sequentially discrete, not countably metacompact. -/
theorem op10310 : Curated100Frontier10310 :=
  ⟨X ℝ, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-10407. Locally compact, unique sequential limits, not locally relatively compact. -/
theorem op10407 : Curated100Frontier10407 :=
  ⟨X ℕ, inferInstance, inferInstance, inferInstance, nonrelative⟩

/-- TBE-OP-10462. Sequentially discrete, weakly locally compact, fails CDH. -/
theorem op10462 : Curated100Frontier10462 :=
  ⟨X ℕ, inferInstance, inferInstance, inferInstance, not_cdh⟩

/-- TBE-OP-10536. Σ-locally compact, unique sequential limits, not locally relatively compact. -/
theorem op10536 : Curated100Frontier10536 :=
  ⟨X ℕ, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, nonrelative⟩

/-- TBE-OP-10578. Core compact, sequentially discrete, not countably paracompact. -/
theorem op10578 : Curated100Frontier10578 :=
  ⟨X ℝ, inferInstance, inferInstance, inferInstance, not_para⟩

/-- TBE-OP-10787. Locally compact, sequentially discrete, fails CDH. -/
theorem op10787 : Curated100Frontier10787 :=
  ⟨X ℕ, inferInstance, inferInstance, inferInstance, not_cdh⟩

/-- TBE-OP-10887. Sequentially discrete, σ-locally compact, fails CDH. -/
theorem op10887 : Curated100Frontier10887 :=
  ⟨X ℕ, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_cdh⟩

/-- TBE-OP-10973. Core compact, sequentially discrete, fails CDH. -/
theorem op10973 : Curated100Frontier10973 :=
  ⟨X ℕ, inferInstance, inferInstance, inferInstance, not_cdh⟩

end

end TopologyByExample.OpenProblems.Solutions.CompactSheets

end _Consolidated_001

-- Source: CuratedWitnesses/UniformUltrafilterOmegaOne.lean
section _Consolidated_002

/-!
# Witnesses from the uniform ultrafilter topology on `ω₁ × ℕ`

The ultrafilter topology of a countably incomplete uniform ultrafilter on `ω₁ × ℕ` is $T_1$,
hyperconnected, locally connected, biconnected and homogeneous, but it is not separable, not
Lindelöf, not Baire and has no countable dispersion set. Being biconnected and locally connected
it is strongly connected; being hyperconnected it is extremally disconnected; a sober
hyperconnected space is Baire, so it is not sober; a space that is not separable is vacuously
countable dense homogeneous; and a hereditarily Lindelöf space is Lindelöf.

These facts settle TBE-OP-9183, 9505, 9642, 10007, 10200, 10414, 10598, 10675 and 10713 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.UniformUltrafilterOmegaOne

open FrontierMined TopologyByExample.UniformUltrafilterOmegaOne

/-- The uniform ultrafilter topology on `ω₁ × ℕ`, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.UniformUltrafilterOmegaOne

attribute [local instance] biconnectedSpace locallyConnectedSpace homogeneousSpace

private theorem stronglyConnected : StronglyConnectedSpace X :=
  stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace

private theorem not_soberSpace : ¬SoberSpace X := fun _ =>
  not_baireSpace SpecializationContractions.sober_hyperconnected_baire

private theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace X := fun _ =>
  not_lindelofSpace inferInstance

/-- TBE-OP-10007: a biconnected space that is neither separable nor sober. -/
theorem op10007 : Curated100Frontier10007 :=
  ⟨X, inferInstance, biconnectedSpace, not_separableSpace, not_soberSpace⟩

/-- TBE-OP-10200: a biconnected countable dense homogeneous space that is not sober. -/
theorem op10200 : Curated100Frontier10200 :=
  ⟨X, inferInstance, biconnectedSpace, not_separable_countableDenseHomogeneous not_separableSpace,
    not_soberSpace⟩

/-- TBE-OP-10414: a biconnected space with no countable dispersion set. -/
theorem op10414 : Curated100Frontier10414 :=
  ⟨X, inferInstance, biconnectedSpace, not_hasCountableDispersionSet⟩

/-- TBE-OP-10598: a homogeneous hyperconnected space that is not Lindelöf. -/
theorem op10598 : Curated100Frontier10598 :=
  ⟨X, inferInstance, homogeneousSpace, inferInstance, not_lindelofSpace⟩

/-- TBE-OP-10675: a homogeneous strongly connected space that is not Lindelöf. -/
theorem op10675 : Curated100Frontier10675 :=
  ⟨X, inferInstance, homogeneousSpace, stronglyConnected, not_lindelofSpace⟩

/-- TBE-OP-10713: a homogeneous hyperconnected space that is not hereditarily Lindelöf. -/
theorem op10713 : Curated100Frontier10713 :=
  ⟨X, inferInstance, homogeneousSpace, inferInstance, not_hereditarilyLindelofSpace⟩

/-- TBE-OP-9183: a biconnected extremally disconnected space that is not separable. -/
theorem op9183 : Curated100Frontier9183 :=
  ⟨X, inferInstance, biconnectedSpace, extremallyDisconnected_of_preirreducibleSpace,
    not_separableSpace⟩

/-- TBE-OP-9505: a homogeneous strongly connected space that is not hereditarily Lindelöf. -/
theorem op9505 : Curated100Frontier9505 :=
  ⟨X, inferInstance, homogeneousSpace, stronglyConnected, not_hereditarilyLindelofSpace⟩

/-- TBE-OP-9642: a biconnected homogeneous space that is not separable. -/
theorem op9642 : Curated100Frontier9642 :=
  ⟨X, inferInstance, biconnectedSpace, homogeneousSpace, not_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.UniformUltrafilterOmegaOne

end

end _Consolidated_002

-- Source: EvenTails.lean
section _Consolidated_003

/-!
# A countable rigid semiregular space with the fixed-point property

On ℕ with an extra symbol ∞, take the following family of nonempty subsets.
Include all singletons, every tail with ∞ adjoined, and the set of even
numbers with ∞ adjoined. Order the family by reverse inclusion and give
it the upper-set topology. The singletons detect the order, so principal
opens are regular open. The first proper tail and the even set have
infinitely many common upper bounds, each maximal. This breaks coherence.

Every increasing sequence has a supremum. Iteration from the bottom
gives a fixed point for any monotone self-map, possibly at ∞. But the
supremum of the chain of tails is isolated, so the space fails the
specialization closure condition of a d-space. Rigidity follows because
only tails begin strictly increasing chains with at least three terms.
The tail order and membership in the tails then distinguish every point.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.EvenTails

open FrontierMined Topology.IsUpperSet

private inductive X
  | tail (n : ℕ)
  | even
  | atom (n : ℕ)
  | tip
  deriving Countable

open X

private def below : X → X → Prop
  | tail m, tail n => m ≤ n
  | tail m, even => m = 0
  | tail m, atom n => m ≤ n
  | tail _, tip => True
  | even, even => True
  | even, atom n => n % 2 = 0
  | even, tip => True
  | atom m, atom n => m = n
  | tip, tip => True
  | _, _ => False

private instance : PartialOrder X where
  le := below
  le_refl x := by cases x <;> simp [below]
  le_trans x y z h k := by
    cases x <;> cases y <;> cases z <;> simp only [below] at h k ⊢ <;> omega
  le_antisymm x y h k := by
    cases x <;> cases y <;> simp only [below] at h k <;> simp <;> omega

private instance : TopologicalSpace X := Topology.upperSet _
private instance : Topology.IsUpperSet X := ⟨rfl⟩

private theorem bottom (x : X) : tail 0 ≤ x := by
  change below _ _
  cases x <;> simp [below]

private theorem atom_max (n : ℕ) : IsMax (atom n) := by
  rintro (_ | _ | m | _) h
  · exact False.elim h
  · exact False.elim h
  · exact (show n = m from h).symm
  · exact False.elim h

private theorem tip_max : IsMax tip := by
  intro x h
  cases x <;> first | exact le_rfl | exact False.elim h

private theorem max_le {x y : X} (h : ∀ z, IsMax z → y ≤ z → x ≤ z) : x ≤ y := by
  cases y with
  | atom n => exact h _ (atom_max n) le_rfl
  | tip => exact h _ tip_max le_rfl
  | even =>
    have a := h _ (atom_max 0) rfl
    have b := h _ tip_max trivial
    cases x <;> change below _ _ at a b ⊢ <;> simp only [below] at a b ⊢
    omega
  | tail n =>
    have a := h _ (atom_max n) (le_refl n)
    have b := h _ (atom_max (n+1)) (Nat.le_succ n)
    have c := h _ tip_max trivial
    cases x <;> change below _ _ at a b c ⊢ <;> simp only [below] at a b c ⊢ <;> omega

private theorem cone_open (x : X) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_regular (x : X) : interior (closure (Ici x)) = Ici x := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (cone_open x))
  intro y hy
  refine max_le fun z hz hyz ↦ ?_
  have hcl := interior_subset (isOpen_iff_isUpperSet.mp isOpen_interior hyz hy)
  obtain ⟨w, hw, hx⟩ := mem_closure_iff.mp hcl _ (cone_open z) self_mem_Ici
  exact le_trans hx (hz hw)

private instance : SemiregularSpace X where
  isTopologicalBasis :=
    isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h ▸ isOpen_interior)
      fun x _ hx ho ↦ ⟨Ici x, cone_regular x, self_mem_Ici,
        fun _ hy ↦ isOpen_iff_isUpperSet.mp ho hy hx⟩

private theorem cone_compact (x : X) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  have hk := h.isCompact_inter _ _ (cone_compact (tail 1)) (IsOpen.isSaturated (cone_open _))
    (cone_compact even) (IsOpen.isSaturated (cone_open _))
  let S := Ici (tail 1) ∩ Ici even
  have hm (x) (hx : x ∈ S) : IsMax x := by
    cases x with
    | atom n => exact atom_max n
    | tip => exact tip_max
    | tail n => exact False.elim hx.2
    | even => exact False.elim (Nat.one_ne_zero hx.1)
  have hf : S.Finite := by
    have hc : S ⊆ ⋃ x : S, Ici x.val := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, self_mem_Ici⟩
    obtain ⟨t, ht⟩ := hk.elim_finite_subcover _ (fun _ ↦ cone_open _) hc
    refine ((t.finite_toSet).image Subtype.val).subset ?_
    intro x hx
    obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp (ht hx)
    exact ⟨y, hy, le_antisymm he (hm _ y.property he)⟩
  have hinj : Function.Injective (fun n ↦ atom (2*n+2)) :=
    fun _ _ e ↦ by have := atom.inj e; omega
  have hr : range (fun n ↦ atom (2*n+2)) ⊆ S := by
    rintro _ ⟨n, rfl⟩
    exact ⟨show 1 ≤ 2*n+2 by omega, show (2*n+2) % 2 = 0 by omega⟩
  exact (infinite_range_of_injective hinj) (hf.subset hr)


private theorem top_tail (x : X) (h : ∀ n, tail n ≤ x) : x = tip := by
  cases x with
  | tail n | atom n => exact ((Nat.lt_succ_self n).not_ge (h (n+1))).elim
  | even => exact (Nat.one_ne_zero (h 1)).elim
  | tip => rfl

private instance : FixedPointProperty X where
  out f hf := by
    have hm : Monotone f := fun _ _ h ↦ specializes_iff_le.mp ((specializes_iff_le.mpr h).map hf)
    by_contra! h
    have nonmax (x : X) (hx : x ≤ f x) (m : IsMax x) : False :=
      h x (le_antisymm (m hx) hx)
    have ht (n : ℕ) : tail n ≤ f (tail n) := by
      induction n with
      | zero => exact bottom _
      | succ n ih =>
        have h' := hm ih
        cases he : f (tail n) with
        | tail k =>
          rw [he] at ih
          have hl : n + 1 ≤ k := Nat.lt_of_le_of_ne ih
            (fun hnk ↦ h _ (he.trans (congrArg tail hnk.symm)))
          exact le_trans (show tail (n+1) ≤ tail k from hl)
            (he ▸ hm (show tail n ≤ tail (n+1) from Nat.le_succ n))
        | atom k => exact (nonmax _ h' (he.symm ▸ atom_max k)).elim
        | tip => exact (nonmax _ h' (he.symm ▸ tip_max)).elim
        | even =>
          rw [he] at h'
          have h'' := hm h'
          cases he' : f even with
          | tail _ => rw [he'] at h'; exact False.elim h'
          | even => exact (h _ he').elim
          | atom k => exact (nonmax _ h'' (he'.symm ▸ atom_max k)).elim
          | tip => exact (nonmax _ h'' (he'.symm ▸ tip_max)).elim
    exact h _ (top_tail _ fun n ↦ le_trans (ht n) (hm (show tail n ≤ tip from trivial)))

private theorem spec {x y : X} : SpecLE x y ↔ x ≤ y :=
  specLE_iff_specializes.trans specializes_iff_le

private theorem not_d : ¬DSpace X := by
  intro h
  have hd : DirectedOn SpecLE (range tail) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨tail (max m n), mem_range_self _, spec.mpr (le_max_left m n),
      spec.mpr (le_max_right m n)⟩
  obtain ⟨x, hx, hc⟩ := h.exists_lub_and_mem_closure _ (range_nonempty tail) hd
  rw [top_tail x (fun n ↦ spec.mp (hx.1 _ (mem_range_self n)))] at hc
  obtain ⟨_, h', n, rfl⟩ := mem_closure_iff.mp hc _ (cone_open tip) self_mem_Ici
  exact False.elim h'

private theorem not_well : ¬WellFilteredSpace X := fun _ ↦ not_d dSpace_of_wellFilteredSpace

private theorem not_sober : ¬SoberSpace X := fun _ ↦ not_well wellFilteredSpace_of_soberSpace

private theorem order (e : X ≃ₜ X) {x y} : e x ≤ e y ↔ x ≤ y :=
  specializes_iff_le.symm.trans (e.isInducing.specializes_iff.trans specializes_iff_le)

private theorem long_chain {x y z : X} (hxy : x ≤ y) (hyz : y ≤ z)
    (hne : x ≠ y) (hne' : y ≠ z) : ∃ n, x = tail n := by
  have h (m : IsMax x) : False := hne (le_antisymm hxy (m hxy))
  have h' (m : IsMax y) : False := hne' (le_antisymm hyz (m hyz))
  cases x with
  | tail n => exact ⟨n, rfl⟩
  | atom n => exact (h (atom_max n)).elim
  | tip => exact (h tip_max).elim
  | even =>
    cases y with
    | tail _ => exact False.elim hxy
    | even => exact (hne rfl).elim
    | atom n => exact (h' (atom_max n)).elim
    | tip => exact (h' tip_max).elim

private theorem tail_le (e : X ≃ₜ X) (n : ℕ) : tail n ≤ e (tail n) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    obtain ⟨k, he⟩ := long_chain
      ((order e).mpr (show tail n ≤ tail (n+1) from Nat.le_succ n))
      ((order e).mpr (show tail (n+1) ≤ tip from trivial))
      (e.injective.ne (fun h ↦ (Nat.ne_of_lt (Nat.lt_succ_self _)) (tail.inj h)))
      (e.injective.ne (by simp))
    rw [he]
    change n ≤ k
    by_contra! hlt
    have hle := ih k hlt
    conv_lhs at hle => rw [← he]
    exact hlt.not_ge ((order e).mp hle)

private theorem fixed_tail (e : X ≃ₜ X) (n : ℕ) : e (tail n) = tail n := by
  refine le_antisymm ?_ (tail_le e n)
  apply (order e.symm).mp
  rw [Homeomorph.symm_apply_apply]
  exact tail_le e.symm n

private theorem trace (e : X ≃ₜ X) (x : X) (n : ℕ) : tail n ≤ e x ↔ tail n ≤ x := by
  calc tail n ≤ e x ↔ e (tail n) ≤ e x := by rw [fixed_tail]
    _ ↔ tail n ≤ x := order e

private theorem fixed_tip (e : X ≃ₜ X) : e tip = tip :=
  top_tail _ fun n ↦ (trace e tip n).mpr trivial

private theorem fixed_even (e : X ≃ₜ X) : e even = even := by
  have h := (order e).mpr (show even ≤ tip from trivial)
  rw [fixed_tip] at h
  cases he : e even with
  | even => rfl
  | tail n => cases e.injective (he.trans (fixed_tail e n).symm)
  | tip => cases e.injective (he.trans (fixed_tip e).symm)
  | atom n => rw [he] at h; exact False.elim h

private instance : RigidSpace X where
  out e := by
    ext x
    cases x with
    | tail n => exact fixed_tail e n
    | tip => exact fixed_tip e
    | even => exact fixed_even e
    | atom n =>
      change e (atom n) = atom n
      cases he : e (atom n) with
      | tail j => cases e.injective (he.trans (fixed_tail e j).symm)
      | tip => cases e.injective (he.trans (fixed_tip e).symm)
      | even => cases e.injective (he.trans (fixed_even e).symm)
      | atom m =>
        have ht := trace e (atom n)
        simp only [he] at ht
        exact congrArg atom (le_antisymm ((ht m).mp (le_refl m)) ((ht n).mpr (le_refl n)))


private instance : UltraconnectedSpace X :=
  ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨tail 0, specializes_iff_le.mpr (bottom x), specializes_iff_le.mpr (bottom y)⟩

private instance : ContractibleSpace X :=
  SpecializationContractions.contractible_of_extremum (tail 0)
    (Or.inl fun x ↦ specializes_iff_le.mpr (bottom x))

private instance : FullyT4Space X where
  pointStar_refinement U ho hc := by
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (show tail 0 ∈ ⋃₀ U by rw [hc]; trivial)
    refine ⟨{V}, by simpa using ho V hv, ?_, ?_⟩
    · rw [sUnion_singleton]
      exact eq_univ_of_forall fun x ↦ isOpen_iff_isUpperSet.mp (ho V hv) (bottom x) hx
    · exact fun _ ↦ ⟨V, hv, fun _ he _ ↦ (mem_singleton_iff.mp he).le⟩

private instance : LocallyCompactSpace X where
  local_compact_nhds x V h := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp h
    exact ⟨Ici x, (cone_open x).mem_nhds self_mem_Ici,
      fun _ hy ↦ hu (isOpen_iff_isUpperSet.mp ho hy hx), cone_compact x⟩

private instance : LocallyConnectedSpace X := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x V hv
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  refine ⟨Ici x, fun _ hy ↦ hu (isOpen_iff_isUpperSet.mp ho hy hx), cone_open x, self_mem_Ici,
    ⟨x, self_mem_Ici⟩, ?_⟩
  rintro A B ha hb hc ⟨a, hxa, hA⟩ ⟨b, hxb, hB⟩
  rcases hc self_mem_Ici with h | h
  · exact ⟨b, hxb, isOpen_iff_isUpperSet.mp ha hxb h, hB⟩
  · exact ⟨a, hxa, hA, isOpen_iff_isUpperSet.mp hb hxa h⟩

private instance : PSpace X where
  isOpen_of_isGδ S h := by
    obtain ⟨U, hu, rfl⟩ := h.eq_iInter_nat
    exact isOpen_iInter hu

private instance : SecondCountableTopology X := by
  have : BSpace X := bSpace_of_alexandrovDiscrete
  have : CSpace X := cSpace_of_bSpace
  exact secondCountableTopology_of_countable_of_cSpace

private instance : HereditarilySeparableSpace X := CompactHausdorff.countable_hereditarilySeparable
private instance : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
private theorem small : #X < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

private instance : WellFoundedLT X := by
  classical
  rw [WellFounded.wellFoundedLT_iff_exists_minimal]
  intro S hs
  by_cases h : ∃ n, tail n ∈ S
  · refine ⟨tail (Nat.find h), Nat.find_spec h, ?_⟩
    intro x hx hl
    cases x with
    | tail m => exact Nat.find_min' h hx
    | _ => exact False.elim hl
  have h' : ∀ n, tail n ∉ S := fun n hn ↦ h ⟨n, hn⟩
  by_cases he : even ∈ S
  · refine ⟨even, he, ?_⟩
    intro x hx hl
    cases x with
    | even => exact le_rfl
    | tail n => exact (h' n hx).elim
    | _ => exact False.elim hl
  obtain ⟨x, hx⟩ := hs
  refine ⟨x, hx, ?_⟩
  intro y hy hl
  cases y with
  | even => exact (he hy).elim
  | tail n => exact (h' n hy).elim
  | atom n => exact atom_max n hl
  | tip => exact tip_max hl

private theorem finite_nonmaximal (S : Set X) :
    {x : X | Minimal (· ∈ S) x ∧ ¬IsMax x}.Finite := by
  let T := {x : X | Minimal (· ∈ S) x ∧ ∃ n, x = tail n}
  have hs : T.Subsingleton := by
    rintro _ ⟨hx, m, rfl⟩ _ ⟨hy, n, rfl⟩
    rcases le_total m n with h | h
    · exact le_antisymm h (hy.2 hx.1 h)
    · exact le_antisymm (hx.2 hy.1 h) h
  refine (hs.finite.insert even).subset ?_
  rintro x ⟨h, h'⟩
  cases x with
  | atom n => exact (h' (atom_max n)).elim
  | tip => exact (h' tip_max).elim
  | even => exact Or.inl rfl
  | tail n => exact Or.inr ⟨h, n, rfl⟩

private instance : HereditarilyParacompactSpace X where
  out S := by
    refine ⟨fun α U ho hc ↦ ?_⟩
    let M := {x : X | Minimal (· ∈ S) x}
    let V (x : M) : Set S := Subtype.val ⁻¹' Ici x.val
    have hv (x : M) : IsOpen (V x) := (cone_open _).preimage continuous_subtypeVal
    refine ⟨M, V, hv, ?_, ?_, ?_⟩
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨y, hxy, hy⟩ := exists_minimal_le_of_wellFoundedLT (· ∈ S) x.val x.property
      exact mem_iUnion.mpr ⟨⟨y, hy⟩, hxy⟩
    · intro x
      refine ⟨Subtype.val ⁻¹' Ici x.val,
        ((cone_open _).preimage continuous_subtypeVal).mem_nhds self_mem_Ici, ?_⟩
      refine (((finite_nonmaximal S).insert x.val).preimage Subtype.val_injective.injOn).subset ?_
      rintro y ⟨z, hy, hx⟩
      by_cases hm : IsMax y.val
      · have he : x.val ≤ y.val := le_trans hx (hm hy)
        exact Or.inl (le_antisymm (y.property.2 x.property he) he)
      exact Or.inr ⟨y.property, hm⟩
    intro x
    let y : S := ⟨x.val, x.property.1⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ a, U a by rw [hc]; trivial)
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (ho i)
    rw [← he] at hi
    refine ⟨i, ?_⟩
    rw [← he]
    exact fun _ hy ↦ isOpen_iff_isUpperSet.mp hw hy hi

public section

/-- TBE-OP-8632. Connected, semiregular, not coherent. -/
theorem op8632 : Curated100Frontier8632 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9209. Semiregular, $T_0$, not sober. -/
theorem op9209 : Curated100Frontier9209 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9371. Alexandrov, fixed-point property, not sober. -/
theorem op9371 : Curated100Frontier9371 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9443. Semiregular, ultraconnected, not coherent. -/
theorem op9443 : Curated100Frontier9443 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9791. Fixed-point property, $P$-space, not well-filtered. -/
theorem op9791 : Curated100Frontier9791 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_well⟩

/-- TBE-OP-9891. Fixed-point property, $P$-space, not a $d$-space. -/
theorem op9891 : Curated100Frontier9891 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-9937. Locally connected, semiregular, not coherent. -/
theorem op9937 : Curated100Frontier9937 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9966. Alexandrov, semiregular, not coherent. -/
theorem op9966 : Curated100Frontier9966 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10174. Normal, semiregular, not coherent. -/
theorem op10174 : Curated100Frontier10174 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10371. Semiregular, simply connected, not coherent. -/
theorem op10371 : Curated100Frontier10371 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10410. Locally compact, semiregular, not coherent. -/
theorem op10410 : Curated100Frontier10410 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10411. Semiregular, strongly connected, not coherent. -/
theorem op10411 : Curated100Frontier10411 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10454. Contractible, semiregular, not coherent. -/
theorem op10454 : Curated100Frontier10454 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10466. Fixed-point property, semiregular, not a $d$-space. -/
theorem op10466 : Curated100Frontier10466 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10467. Rigid, semiregular, not a $d$-space. -/
theorem op10467 : Curated100Frontier10467 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10502. Semiregular, $T_0$, not a $d$-space. -/
theorem op10502 : Curated100Frontier10502 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10529. Fully $T_4$, semiregular, not coherent. -/
theorem op10529 : Curated100Frontier10529 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10580. Countable, fixed-point property, not a $d$-space. -/
theorem op10580 : Curated100Frontier10580 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10626. Rigid, semiregular, not coherent. -/
theorem op10626 : Curated100Frontier10626 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10779. Core compact, semiregular, not coherent. -/
theorem op10779 : Curated100Frontier10779 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10800. Fixed-point property, hereditarily separable, not a $d$-space. -/
theorem op10800 : Curated100Frontier10800 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10801. Fixed-point property, second countable, not a $d$-space. -/
theorem op10801 : Curated100Frontier10801 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-10847. Fixed-point property, semiregular, not sober. -/
theorem op10847 : Curated100Frontier10847 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10867. Rigid, semiregular, not sober. -/
theorem op10867 : Curated100Frontier10867 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10954. Size below the continuum, fixed-point property, not a $d$-space. -/
theorem op10954 : Curated100Frontier10954 :=
  ⟨X, inferInstance, small, inferInstance, not_d⟩

/-- TBE-OP-11033. Fixed-point property, semiregular, not coherent. -/
theorem op11033 : Curated100Frontier11033 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-11037. $P$-space, semiregular, not coherent. -/
theorem op11037 : Curated100Frontier11037 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-11058. Fixed-point property, countable dispersion set, not a $d$-space. -/
theorem op11058 : Curated100Frontier11058 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-11059. Fixed-point property, $σ$-locally finite base, not a $d$-space. -/
theorem op11059 : Curated100Frontier11059 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_d⟩

/-- TBE-OP-11137. Hereditarily paracompact, semiregular, not coherent. -/
theorem op11137 : Curated100Frontier11137 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

end

end TopologyByExample.OpenProblems.Solutions.EvenTails

end _Consolidated_003

-- Source: NoetherianSemiregular.lean
section _Consolidated_004

/-!
# Noetherian semiregular spaces: thirteen catalogue questions

A Noetherian semiregular space has only finitely many open sets
(`TopologicalSpace.NoetherianSpace.finite_setOf_isOpen_of_semiregularSpace`). Such a space is
Alexandrov-discrete, second countable and Baire, so it is first countable, Fréchet–Urysohn,
sequential, radial, of countable tightness, hereditarily separable, separable, of weight at most
the continuum, a P-space and locally path connected, and it has a σ-locally finite base. This
answers TBE-OP-9070, 9729, 9731, 9767, 9805, 9870, 10228, 10504, 10605, 10606, 10618, 11008 and
11066 negatively.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NoetherianSemiregular

open FrontierMined CompactHausdorff

/-- TBE-OP-9729. A Noetherian semiregular space is first countable. -/
theorem op9729 : ¬Curated100Frontier9729 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9731. A Noetherian semiregular space is Fréchet–Urysohn. -/
theorem op9731 : ¬Curated100Frontier9731 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9870. A Noetherian semiregular space is sequential. -/
theorem op9870 : ¬Curated100Frontier9870 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9767. A Noetherian semiregular space has countable tightness. -/
theorem op9767 : ¬Curated100Frontier9767 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h sequential_countablyTight

/-- TBE-OP-10228. A Noetherian semiregular space is radial. -/
theorem op10228 : ¬Curated100Frontier10228 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h frechetUrysohn_radial

/-- TBE-OP-9805. A Noetherian semiregular space is Alexandrov-discrete. -/
theorem op9805 : ¬Curated100Frontier9805 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.alexandrovDiscrete_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-10504. A Noetherian semiregular space is hereditarily separable: it is second
countable, and so is each of its subspaces. -/
theorem op10504 : ¬Curated100Frontier10504 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h ⟨fun _ ↦ inferInstance⟩

/-- TBE-OP-10605. A Noetherian semiregular space is separable. -/
theorem op10605 : ¬Curated100Frontier10605 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-10606. A Noetherian semiregular space has weight at most the continuum: its open sets
form a finite base. -/
theorem op10606 : ¬Curated100Frontier10606 := by
  rintro ⟨X, _, _, _, h⟩
  exact h ⟨⟨_, isTopologicalBasis_opens,
    (NoetherianSpace.finite_setOf_isOpen_of_semiregularSpace.countable.le_aleph0).trans
      Cardinal.aleph0_le_continuum⟩⟩

/-- TBE-OP-10618. A Noetherian semiregular space is a Baire space. -/
theorem op10618 : ¬Curated100Frontier10618 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.baireSpace_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-9070. A Noetherian semiregular space has a σ-locally finite base. -/
theorem op9070 : ¬Curated100Frontier9070 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.secondCountableTopology_of_semiregularSpace (X := X)
  exact h inferInstance

/-- TBE-OP-11008. A Noetherian semiregular space is a P-space. -/
theorem op11008 : ¬Curated100Frontier11008 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.alexandrovDiscrete_of_semiregularSpace (X := X)
  exact h alexandrov_pSpace

/-- TBE-OP-11066. A Noetherian semiregular space is locally path connected. -/
theorem op11066 : ¬Curated100Frontier11066 := by
  rintro ⟨X, _, _, _, h⟩
  have := NoetherianSpace.alexandrovDiscrete_of_semiregularSpace (X := X)
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.NoetherianSemiregular

end

end _Consolidated_004

-- Source: TbeOp6655/DiscreteReals.lean
section _Consolidated_005

/-!
# Further properties of the finite support extension of the discrete reals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.DiscreteReals

open FrontierMined FiniteSupportExtension Cardinal

private abbrev Space := FiniteSupportExtension (WithDiscreteTopology ℝ)

private theorem size : #Space = 𝔠 :=
  mk_eq.trans ((mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real)

private theorem anti : AnticompactSpace Space := anticompact_of_discrete

private theorem has_ultraconnected : UltraconnectedSpace Space := inferInstance

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence Space) := by
  have := anti
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- TBE-OP-8194 follows from the finite support extension of the discrete reals. -/
theorem op8194 : Curated100Frontier8194 :=
  ⟨Space, inferInstance, anti, size, has_ultraconnected⟩

/-- TBE-OP-9840 follows from the finite support extension of the discrete reals. -/
theorem op9840 : Curated100Frontier9840 :=
  ⟨Space, inferInstance, size, has_ultraconnected, no_nontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.DiscreteReals

end

end _Consolidated_005

-- Source: TbeOp6683.lean
section _Consolidated_006

/-!
# TBE-OP-6683 and related questions about weak separation

A compact neighbourhood supplies enough of the diagonal to separate two points when
the square is KC. For paths, uniqueness of sequential limits already allows the
extraction of an arc.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6683

open FrontierMined

/-! ### Injective paths in KC spaces -/

/-! ### Compact neighbourhoods -/

/-- TBE-OP-6683. A locally relatively compact space with KC square is regular. -/
theorem op6683 : ¬ Curated100Frontier6683 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-6776. A σ-locally compact space with KC square is Hausdorff. -/
theorem op6776 : ¬ Curated100Frontier6776 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  exact hn t2Space_of_weaklyLocallyCompactSpace_of_kcSquare

/-- TBE-OP-7276. A σ-locally compact space with KC square is paracompact. -/
theorem op7276 : ¬ Curated100Frontier7276 := by
  rintro ⟨X, t, hKC, ⟨hσ, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-7670. A σ-locally compact space with KC square is semiregular. -/
theorem op7670 : ¬ Curated100Frontier7670 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-7739. A locally relatively compact space with KC square is semiregular. -/
theorem op7739 : ¬ Curated100Frontier7739 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-8286. A σ-locally compact space with KC square is sober. -/
theorem op8286 : ¬ Curated100Frontier8286 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn soberSpace_of_t2Space

/-- TBE-OP-8288. A σ-locally compact space with KC square is Baire. -/
theorem op8288 : ¬ Curated100Frontier8288 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-8379. A locally relatively compact space with KC square is sober. -/
theorem op8379 : ¬ Curated100Frontier8379 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn soberSpace_of_t2Space

/-- TBE-OP-8381. A locally relatively compact space with KC square is Baire. -/
theorem op8381 : ¬ Curated100Frontier8381 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-! ### Paths in spaces with unique sequential limits -/

attribute [local instance] kcSpace_of_t2Space kcSpace_of_kcSquare
  uniqueSequentialLimitsSpace_of_kcSpace

/-- TBE-OP-8675. An injective path contradicts the cardinal bound. -/
theorem op8675 : ¬ Curated100Frontier8675 := by
  rintro ⟨X, t, h, hUS, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8679. A KC space below the continuum is totally path disconnected. -/
theorem op8679 : ¬ Curated100Frontier8679 := by
  rintro ⟨X, t, h, hKC, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8689. A space with KC square below the continuum is totally path disconnected. -/
theorem op8689 : ¬ Curated100Frontier8689 := by
  rintro ⟨X, t, h, hKC, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8690. A Hausdorff space below the continuum is totally path disconnected. -/
theorem op8690 : ¬ Curated100Frontier8690 := by
  rintro ⟨X, t, h, hT, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8881. Path connectedness and uniqueness of sequential limits give arc connectedness. -/
theorem op8881 : ¬ Curated100Frontier8881 := by
  rintro ⟨X, t, hP, hUS, hn⟩
  exact hn injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-8953. A path-connected KC space is arc connected. -/
theorem op8953 : ¬ Curated100Frontier8953 := by
  rintro ⟨X, t, hKC, hP, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-8978. A contractible space with KC square is arc connected. -/
theorem op8978 : ¬ Curated100Frontier8978 := by
  rintro ⟨X, t, hC, hKC, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9073. A contractible KC space is arc connected. -/
theorem op9073 : ¬ Curated100Frontier9073 := by
  rintro ⟨X, t, hC, hKC, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9074. A simply connected space with KC square is arc connected. -/
theorem op9074 : ¬ Curated100Frontier9074 := by
  rintro ⟨X, t, hKC, hS, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9192. A path-connected space with KC square is arc connected. -/
theorem op9192 : ¬ Curated100Frontier9192 := by
  rintro ⟨X, t, hKC, hP, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9421. A locally path-connected space with KC square is locally arc connected. -/
theorem op9421 : ¬ Curated100Frontier9421 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  exact hn (.of_kcSpace
    locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9431. A simply connected KC space is arc connected. -/
theorem op9431 : ¬ Curated100Frontier9431 := by
  rintro ⟨X, t, hKC, hS, hn⟩
  exact hn (.of_kcSpace
    injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9475. A locally path-connected KC space is locally arc connected. -/
theorem op9475 : ¬ Curated100Frontier9475 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  exact hn (.of_kcSpace
    locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9656. Simple connectedness and unique sequential limits give arc connectedness. -/
theorem op9656 : ¬ Curated100Frontier9656 := by
  rintro ⟨X, t, hS, hUS, hn⟩
  exact hn injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-9912. Contractibility and unique sequential limits give arc connectedness. -/
theorem op9912 : ¬ Curated100Frontier9912 := by
  rintro ⟨X, t, hC, hUS, hn⟩
  exact hn injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-9962. Unique sequential limits turn local path connectedness into local
arc connectedness. -/
theorem op9962 : ¬ Curated100Frontier9962 := by
  rintro ⟨X, t, hL, hUS, hn⟩
  exact hn locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp6683

end

end _Consolidated_006

-- Source: TbeOpFirstCountableGroupAndStoneGroup.lean
section _Consolidated_007

/-!
# Solutions to 10 frontier problems on topological groups (`TBE-OP-7775`..`9823`)

1. By the Birkhoff–Kakutani theorem
   (`TopologyByExample.pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable`), every
   first-countable topological group is pseudometrizable, hence normal, perfectly normal,
   paracompact, hereditarily paracompact, fully `T₄`, metacompact, countably paracompact,
   countably metacompact, and admits a `σ`-locally finite base. This refutes `TBE-OP-7775`,
   `7805`, `8010`, `8097`, `8141`, `8594`, `8940`, and `9029` in ZFC.
2. The uncountable power `ℝ ^ ω₁` is a contractible (hence simply connected) abelian topological
   group that is not normal by Stone's factor obstruction (`TopologyByExample.StoneFactors`). This
   resolves `TBE-OP-9201` and `TBE-OP-9823` positively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpFirstCountableGroupAndStoneGroup

private theorem fullyT4_of_pseudoMetrizable {X : Type*} [TopologicalSpace X]
    [PseudoMetrizableSpace X] : FullyT4Space X := by
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

/-- Refutation of `TBE-OP-7775`: every first-countable topological group is pseudometrizable, hence
paracompact and countably metacompact. -/
theorem not_curated100Frontier7775 : ¬ Curated100Frontier7775 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7805`: every first-countable topological group is pseudometrizable, hence
paracompact and countably paracompact. -/
theorem not_curated100Frontier7805 : ¬ Curated100Frontier7805 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8010`: every first-countable topological group is pseudometrizable, hence
fully `T₄`. -/
theorem not_curated100Frontier8010 : ¬ Curated100Frontier8010 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  exact hnot fullyT4_of_pseudoMetrizable

/-- Refutation of `TBE-OP-8097`: every first-countable topological group is pseudometrizable, hence
normal. -/
theorem not_curated100Frontier8097 : ¬ Curated100Frontier8097 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8141`: every first-countable topological group is pseudometrizable, hence
metacompact. -/
theorem not_curated100Frontier8141 : ¬ Curated100Frontier8141 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8594`: every first-countable topological group is pseudometrizable, hence
perfectly normal. -/
theorem not_curated100Frontier8594 : ¬ Curated100Frontier8594 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8940`: every first-countable topological group is pseudometrizable, hence
hereditarily paracompact. -/
theorem not_curated100Frontier8940 : ¬ Curated100Frontier8940 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot ⟨fun _ ↦ inferInstance⟩

/-- Refutation of `TBE-OP-9029`: every first-countable topological group is pseudometrizable, hence
admits a `σ`-locally finite base. -/
theorem not_curated100Frontier9029 : ¬ Curated100Frontier9029 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  exact hnot sigmaLocallyFiniteBase_of_pseudoMetrizableSpace

private abbrev UncountableIndex : Type := (Cardinal.aleph 1).out

private abbrev RealUncountablePower : Type := UncountableIndex → ℝ

private theorem realUncountablePower_admitsGroup :
    AdmitsTopologicalGroupStructure RealUncountablePower := by
  let g : Group RealUncountablePower :=
    inferInstanceAs (Group (Multiplicative RealUncountablePower))
  have htg : @IsTopologicalGroup RealUncountablePower _ g :=
    @IsTopologicalGroup.mk RealUncountablePower _ g
      (@ContinuousMul.mk RealUncountablePower _ g.toMul
        (continuous_add (M := RealUncountablePower)))
      (@ContinuousInv.mk RealUncountablePower _ g.toInv
        (continuous_neg (G := RealUncountablePower)))
  exact ⟨g, htg⟩

private theorem realUncountablePower_contractible :
    ContractibleSpace RealUncountablePower := by
  refine ⟨⟨{
    toFun := ContinuousMap.const _ ()
    invFun := ContinuousMap.const _ (0 : RealUncountablePower)
    left_inv := ⟨{
      toFun := fun p ↦ (p.1 : ℝ) • p.2
      continuous_toFun := (continuous_subtypeVal.comp continuous_fst).smul continuous_snd
      map_zero_left := fun x ↦ by simp
      map_one_left := fun x ↦ by simp
    }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩
  }⟩⟩

private theorem realUncountablePower_not_normal :
    ¬ NormalSpace RealUncountablePower := by
  intro hnorm
  have hcount := countable_non_countablyCompact_factors_of_normal_pi
    (ι := UncountableIndex) (X := fun _ ↦ ℝ)
  have hR_not_cc : ¬ CountablyCompactSpace ℝ := by
    intro hcc
    have hcov : (univ : Set ℝ) ⊆ ⋃ n : ℕ, Ioo (-(n : ℝ)) (n : ℝ) := by
      intro x _
      obtain ⟨n, hn⟩ := exists_nat_gt |x|
      have h1 := abs_lt.mp hn
      exact mem_iUnion.mpr ⟨n, h1.1, h1.2⟩
    obtain ⟨t, ht⟩ := hcc.isCountablyCompact_univ.elim_finite_subcover
      (fun _ ↦ isOpen_Ioo) hcov
    let N : ℕ := t.sup id + 1
    have hmem := ht (mem_univ (N : ℝ))
    rcases mem_iUnion₂.mp hmem with ⟨n, hnt, _, hnlt⟩
    have hnle : (n : ℝ) ≤ (N : ℝ) := by
      exact_mod_cast le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
    linarith
  have hall : {i : UncountableIndex | ¬ CountablyCompactSpace ℝ} = univ :=
    eq_univ_iff_forall.mpr fun _ ↦ hR_not_cc
  rw [hall] at hcount
  have hle : Cardinal.mk UncountableIndex ≤ Cardinal.aleph0 := by
    rw [← Cardinal.mk_univ]
    exact Cardinal.le_aleph0_iff_set_countable.mpr hcount
  rw [Cardinal.mk_out] at hle
  exact not_lt_of_ge hle (by simp)

/-- Resolution of `TBE-OP-9201`: `ℝ ^ ω₁` is a contractible non-normal topological group. -/
theorem curated100Frontier9201 : Curated100Frontier9201 :=
  ⟨RealUncountablePower, inferInstance, realUncountablePower_admitsGroup,
    realUncountablePower_contractible, realUncountablePower_not_normal⟩

/-- Resolution of `TBE-OP-9823`: `ℝ ^ ω₁` is a simply connected non-normal topological group. -/
theorem curated100Frontier9823 : Curated100Frontier9823 := by
  have : ContractibleSpace RealUncountablePower := realUncountablePower_contractible
  exact ⟨RealUncountablePower, inferInstance, realUncountablePower_admitsGroup,
    inferInstance, realUncountablePower_not_normal⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpFirstCountableGroupAndStoneGroup

end

end _Consolidated_007

-- Source: UltrafilterCoherence.lean
section _Consolidated_008

/-!
# A hyperconnected space with discrete convergent sequences

Attach the free ultrafilter topology to the entire doubled ultrafilter space.
The base keeps its two compact sheets with noncompact intersection. Two
different constant extensions of the identity on the natural numbers control
sequences at the base.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterCoherence

open FrontierMined

open UltrafilterCap

private abbrev D := DoubleUltrafilter.Space
private abbrev X := UltrafilterCap (univ : Set D)

private theorem large {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    natPt ⁻¹' U ∈ hyperfilter ℕ :=
  (UltrafilterCap.isOpen_iff.mp ho).2 x hx (by cases x <;> trivial)

private instance : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem (inter_mem (large hu hx) (large hv hy))
    exact ⟨natPt n, trivial, hn, hn'⟩

private instance : TotallyDisconnectedSpace D where
  isTotallyDisconnected_univ := by
    intro s _ hs
    have hp := (hs.image WithOrigins.proj WithOrigins.continuous_proj.continuousOn).subsingleton
    intro a ha b hb
    have hfin : s.Finite := by
      refine (finite_range (fun i : Bool ↦ WithOrigins.mk (p := DoubleUltrafilter.point)
        (WithOrigins.proj a) i)).subset ?_
      intro z hz
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
      have he := hp (mem_image_of_mem _ ha) (mem_image_of_mem _ hz)
      exact ⟨i, by rw [he, WithOrigins.proj_mk]⟩
    exact (hs.isDiscrete_iff_subsingleton.mp hfin.isDiscrete) ha hb

private instance : BiconnectedSpace X := biconnectedSpace inferInstance
private instance : LocallyConnectedSpace X := locallyConnectedSpace_of_preirreducibleSpace

private theorem non_sober : ¬SoberSpace X := by
  intro _
  obtain ⟨x, hx⟩ := QuasiSober.sober (S := (univ : Set X))
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩ isClosed_univ
  change closure {x} = Set.univ at hx
  rw [closure_singleton] at hx
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.mp (hx.symm ▸ mem_univ y))

private theorem saturated (S : Set X) : IsSaturated S := by
  refine Subset.antisymm ?_ (subset_saturation S)
  intro x hx
  by_contra hn
  exact (hx {x}ᶜ ⟨isOpen_compl_singleton, fun y hy he ↦ hn ((mem_singleton_iff.mp he) ▸ hy)⟩)
    (mem_singleton _)

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  have he : IsEmbedding (basePt : D → X) := isClosedEmbedding_basePt.isEmbedding
  rw [he.isCompact_iff, Set.image_inter he.injective]
  exact h.isCompact_inter _ _ (hk.image he.continuous) (saturated _)
    (hl.image he.continuous) (saturated _)

private abbrev N := UltrafilterTopology (hyperfilter ℕ)

private def label (n : ℕ) : X → N :=
  Sum.elim id (fun _ ↦ n)

private theorem continuous_label (n : ℕ) : Continuous (label n) := by
  apply continuous_def.mpr
  intro U ho
  rcases UltrafilterTopology.isOpen_iff.mp ho with h | rfl
  · refine isOpen_of_large ?_ (UltrafilterTopology.mem_filter.mp h)
    exact ho.preimage (continuous_const (X := D) (y := (show N from n)))
  simp

private theorem labels {u : ℕ → X} {x : X} (hu : Tendsto u atTop (𝓝 x)) (n : ℕ) :
    ∀ᶠ k in atTop, label n (u k) = label n x := by
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  have := UltrafilterTopology.t1Space_hyperfilter
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := N)
  exact SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    (((continuous_label n).tendsto x).comp hu)

private instance : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x hu := by
    have he := (labels hu 0).and (labels hu 1)
    cases x with
    | inl n =>
      filter_upwards [he] with k hk
      cases hu' : u k with
      | inl m =>
        rw [hu'] at hk
        exact congrArg (natPt : ℕ → X) (show m = n from hk.1)
      | inr d =>
        rw [hu'] at hk
        exact (Nat.zero_ne_one ((show 0 = n from hk.1).trans (show 1 = n from hk.2).symm)).elim
    | inr d =>
      let v := Sum.elim (fun _ : ℕ ↦ d) id ∘ u
      have hev : u =ᶠ[atTop] (basePt : D → X) ∘ v := by
        filter_upwards [he] with k hk
        change u k = basePt (Sum.elim (fun _ : ℕ ↦ d) id (u k))
        cases hu' : u k with
        | inl m =>
          rw [hu'] at hk
          exact (Nat.zero_ne_one ((show m = 0 from hk.1).symm.trans (show m = 1 from hk.2))).elim
        | inr z => rfl
      have := DoubleUltrafilter.sequentiallyDiscreteSpace
      have hv : Tendsto v atTop (𝓝 d) :=
        (isClosedEmbedding_basePt (K := univ)).isEmbedding.tendsto_nhds_iff.mpr (hu.congr' hev)
      filter_upwards [hev, SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hv] with k hk hh
      exact hk.trans (congrArg (basePt : D → X) hh)

private instance : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem no_seq : ¬HasNontrivialConvergentSequence X := by
  rintro ⟨f, x, hi, ht⟩
  obtain ⟨n, hn⟩ := eventually_atTop.mp
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht)
  exact (Nat.ne_of_lt (Nat.lt_succ_self n)) (hi ((hn n le_rfl).trans (hn _ (Nat.le_succ n)).symm))

private theorem countable_coherent (Y : Type) [TopologicalSpace Y] [Countable Y]
    [UniqueSequentialLimitsSpace Y] : CoherentSpace Y where
  isCompact_inter K L hk _ hl _ := by
    refine (Set.to_countable _).isLindelof.isCompact (IsCountablyCompact.of_seq_clusterPt ?_)
    intro s hs
    obtain ⟨φ, hf, h⟩ := CountableCoherentCore.exists_subsequence_converging_at_cluster_points s
    have he : ∀ᶠ n in atTop, (s ∘ φ) n ∈ K ∩ L := hf.eventually hs
    obtain ⟨a, ha, hat⟩ := hk.exists_mapClusterPt_of_frequently
      (he.mono fun _ h ↦ h.1).frequently
    obtain ⟨b, hb, hbt⟩ := hl.exists_mapClusterPt_of_frequently
      (he.mono fun _ h ↦ h.2).frequently
    obtain rfl := UniqueSequentialLimitsSpace.eq_of_tendsto (h _ hat) (h _ hbt)
    exact ⟨a, ⟨ha, hb⟩, hat.of_comp hf⟩

private theorem small (A : Set X) (hc : IsClosed A) (hs : natPt ⁻¹' A ∉ hyperfilter ℕ) :
    IsMeagre A := by
  suffices IsNowhereDense A from this.isMeagre
  rw [IsNowhereDense, hc.closure_eq]
  exact eq_empty_of_forall_notMem fun _ hx ↦ hs
    (mem_of_superset (large isOpen_interior hx) (preimage_mono interior_subset))

private theorem meagre : IsMeagre (Set.univ : Set X) := by
  have hb : IsMeagre (range (basePt : D → X)) := by
    apply small _ isClosedEmbedding_basePt.isClosed_range
    intro h
    obtain ⟨_, _, he⟩ := Ultrafilter.nonempty_of_mem h
    exact Sum.inr_ne_inl he
  have hn (n : ℕ) : IsMeagre ({natPt n} : Set X) := by
    apply small _ isClosed_singleton
    intro h
    have hc : {n}ᶜ ∈ hyperfilter ℕ :=
      hyperfilter_le_cofinite (finite_singleton n).compl_mem_cofinite
    obtain ⟨m, hm, he⟩ := Ultrafilter.nonempty_of_mem (inter_mem hc h)
    exact hm (Sum.inl.inj (mem_singleton_iff.mp he))
  refine (hb.union (isMeagre_iUnion hn)).mono ?_
  rintro (n | d) _
  · exact Or.inr (mem_iUnion.mpr ⟨n, rfl⟩)
  exact Or.inl (mem_range_self _)

private theorem weight : WeightAtMostContinuum X := by
  have := StoneCechNaturals.separableSpace
  obtain ⟨B, hb, hc⟩ :=
    (CompactHausdorff.separable_regular_weightAtMostContinuum (X := Ultrafilter ℕ)).out
  let A := B ∪ {∅}
  let H := {s : Set ℕ | s ∈ hyperfilter ℕ}
  let basic (p : H × Bool × A) : Set X :=
    natPt '' p.1.val ∪ basePt '' (WithOrigins.chart p.2.1 '' p.2.2.val : Set D)
  refine ⟨range basic, ?_, ?_⟩
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨⟨⟨s, hs⟩, i, ⟨b, h⟩⟩, rfl⟩
      apply isOpen_of_large
      · have hbo : IsOpen b := by
          rcases h with h | he
          · exact hb.isOpen h
          rw [show b = ∅ from he]
          exact isOpen_empty
        have hz : (basePt : D → X) ⁻¹' (natPt '' s) = ∅ := by
          apply eq_empty_of_forall_notMem
          rintro d ⟨n, _, he⟩
          exact Sum.inl_ne_inr he
        simp only [basic, preimage_union, hz, empty_union,
          preimage_image_eq _ (show Function.Injective (basePt : D → X) from Sum.inr_injective)]
        exact (WithOrigins.isOpenEmbedding_chart i).isOpenMap b hbo
      exact mem_of_superset hs fun n hn ↦ Or.inl (mem_image_of_mem _ hn)
    intro x U hx hu
    let s : H := ⟨natPt ⁻¹' U, large hu hx⟩
    have sub : (natPt : ℕ → X) '' s.val ⊆ U := image_preimage_subset _ _
    cases x with
    | inl n =>
      refine ⟨_, mem_range_self (f := basic) (s, false, ⟨∅, Or.inr rfl⟩),
        Or.inl (mem_image_of_mem _ hx), ?_⟩
      simpa [basic] using sub
    | inr d =>
      obtain ⟨v, i, rfl⟩ := WithOrigins.exists_mk d
      obtain ⟨b, h, hv, hbu⟩ := hb.exists_subset_of_mem_open
        (show v ∈ WithOrigins.chart i ⁻¹' ((basePt : D → X) ⁻¹' U) from hx)
        ((UltrafilterCap.isOpen_iff.mp hu).1.preimage (WithOrigins.continuous_chart i))
      exact ⟨_, mem_range_self (f := basic) (s, i, ⟨b, Or.inl h⟩),
        Or.inr (mem_image_of_mem _ (mem_image_of_mem _ hv)),
        union_subset sub (image_subset_iff.mpr (image_subset_iff.mpr hbu))⟩
  have hA : #A ≤ 𝔠 := by
    refine (mk_union_le _ _).trans ?_
    rw [mk_singleton]
    exact (add_le_add hc (one_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_add_self
  have hH : #H ≤ 𝔠 := by
    apply (mk_set_le H).trans
    simp [mk_set, two_power_aleph0]
  have hB : #Bool ≤ 𝔠 := (show #Bool ≤ ℵ₀ from mk_le_aleph0).trans aleph0_le_continuum
  refine (show #(range basic) ≤ #(H × Bool × A) from mk_range_le).trans ?_
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' hH ((mul_le_mul' hB hA).trans_eq continuum_mul_self)).trans_eq
    continuum_mul_self

public section

/-- TBE-OP-7193. Sequentially discrete, not coherent, not second category. -/
theorem op7193 : Curated100Frontier7193 :=
  ⟨X, inferInstance, inferInstance, incoherent, not_not_intro meagre⟩

/-- TBE-OP-7896. Not coherent, not has a nontrivial convergent sequence, not second category. -/
theorem op7896 : Curated100Frontier7896 :=
  ⟨X, inferInstance, incoherent, no_seq, not_not_intro meagre⟩

/-- TBE-OP-8262. Biconnected, sequentially discrete, not coherent. -/
theorem op8262 : Curated100Frontier8262 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8491. Connected, sequentially discrete, not coherent. -/
theorem op8491 : Curated100Frontier8491 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8633. Hyperconnected, sequentially discrete, not coherent. -/
theorem op8633 : Curated100Frontier8633 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8956. Locally connected, sequentially discrete, not coherent. -/
theorem op8956 : Curated100Frontier8956 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8957. Sequentially discrete, strongly connected, not coherent. -/
theorem op8957 : Curated100Frontier8957 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9109. Sequentially discrete, weight at most $\mathfrak{c}$, not coherent. -/
theorem op9109 : Curated100Frontier9109 :=
  ⟨X, inferInstance, inferInstance, weight, incoherent⟩

/-- TBE-OP-9441. Locally connected, unique sequential limits, not coherent. -/
theorem op9441 : Curated100Frontier9441 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9928. Biconnected, unique sequential limits, not coherent. -/
theorem op9928 : Curated100Frontier9928 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10373. Weight at most $\mathfrak{c}$, not coherent, not has a nontrivial convergent
  sequence. -/
theorem op10373 : Curated100Frontier10373 :=
  ⟨X, inferInstance, weight, incoherent, no_seq⟩

/-- TBE-OP-10409. Hyperconnected, unique sequential limits, not coherent. -/
theorem op10409 : Curated100Frontier10409 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10457. Unique sequential limits, weight at most $\mathfrak{c}$, not coherent. -/
theorem op10457 : Curated100Frontier10457 :=
  ⟨X, inferInstance, inferInstance, weight, incoherent⟩

/-- TBE-OP-11097. Biconnected, not coherent, not sober. -/
theorem op11097 : Curated100Frontier11097 :=
  ⟨X, inferInstance, inferInstance, incoherent, non_sober⟩

/-- TBE-OP-8966. Unique sequential limits imply coherence on a countable space. -/
theorem op8966 : ¬Curated100Frontier8966 := by
  rintro ⟨Y, _, hY, hL, h⟩
  exact h (countable_coherent Y)

end

end TopologyByExample.OpenProblems.Solutions.UltrafilterCoherence

end _Consolidated_008
