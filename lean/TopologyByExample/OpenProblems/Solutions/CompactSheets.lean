/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.WeakConvergence
import Mathlib.Analysis.Real.Cardinality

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
