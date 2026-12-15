/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, David R. MacIver
-/
module

import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Real.Cardinality
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.MetricSpace.Perfect
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.StandardStoneDiscrete
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWSuspendedPlane
import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.FragaRodriguesWallace
public import TopologyByExample.Spaces.HomogeneousCellularity.Properties
public import TopologyByExample.Spaces.KleinBottleCDH
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.RigidCubeQuotient.Puncture
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.SequenceLinePreimageInBetaD
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BernsteinRecursion
public import TopologyByExample.Theorems.BiconnectedStrong
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FirstCountableLinearlyLindelofCh
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormalSeparable
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HyperconnectedSobriety
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderConnectedIntervals
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesCompactness
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
import all TopologyByExample.OpenProblems.Resolved.MultiCataloguePart12
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Spaces.DoubleEndpointUS
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.UniqueSequentialPaths

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart02`

Consolidated from 20 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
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

-- Source: ConvexThickening.lean
section _Consolidated_002


/-!
# Contractible, locally arc connected spaces with unique sequential limits

For a space X take the convex space of finitely supported monotone set functions f
with f(A) + f(Aᶜ) = 1. Give it the topology generated by f(U) > a for open U.
Point masses embed X. The subbasic conditions are convex, and interpolation to a
fixed function is continuous.

If every countable subspace of X is Hausdorff, this construction has unique
sequential limits. Indeed, we can separate the relevant parts of two putative
limits by sets that are disjoint on the union of all supports in sight.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.ConvexThickening

open FrontierMined

noncomputable section

private structure Thick (X : Type) where
  val : Set X → ℝ
  supp : ∃ S : Set X, S.Finite ∧ ∀ A B, S ∩ A ⊆ B → val A ≤ val B
  compl : ∀ A, val A + val Aᶜ = 1

variable {X : Type} [TopologicalSpace X]

private def subbase (X : Type) [TopologicalSpace X] : Set (Set (Thick X)) :=
  {W | ∃ U : Set X, IsOpen U ∧ ∃ a : ℝ, W = {f | a < f.val U}}

private instance : TopologicalSpace (Thick X) := generateFrom (subbase X)

private theorem open_gt {U : Set X} (hU : IsOpen U) (a : ℝ) :
    IsOpen {f : Thick X | a < f.val U} :=
  isOpen_generateFrom_of_mem ⟨U,hU,a,rfl⟩

private def point (x : X) : Thick X := by
  classical
  refine ⟨fun A ↦ if x ∈ A then 1 else 0, ⟨{x},finite_singleton x,?_⟩, ?_⟩
  · intro A B h
    by_cases hx : x ∈ A
    · simp [hx, h ⟨rfl,hx⟩]
    split_ifs <;> simp_all
  · intro A
    by_cases hx : x ∈ A <;> simp [hx]

omit [TopologicalSpace X] in
private theorem point_preimage (U : Set X) :
    point ⁻¹' {f : Thick X | 0 < f.val U} = U := by
  ext x
  by_cases hx : x ∈ U <;> simp [point,hx]

private theorem embedding : IsEmbedding (point : X → Thick X) := by
  have hc : Continuous (point : X → Thick X) := by
    apply continuous_generateFrom_iff.mpr
    rintro _ ⟨U,hU,a,rfl⟩
    by_cases h : a < 0
    · convert isOpen_univ (X := X) using 1
      ext x
      by_cases hx : x ∈ U <;> simp [point,hx,h,h.trans zero_lt_one]
    by_cases h' : a < 1
    · convert hU using 1
      ext x
      by_cases hx : x ∈ U <;> simp [point,hx,h,h']
    convert isOpen_empty (X := X) using 1
    ext x
    by_cases hx : x ∈ U <;> simp [point,hx,h,h']
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (map_le_iff_le_comap.mp (hc.tendsto x)) ?_, ?_⟩
  · intro s hs
    obtain ⟨U,hU,ho,hx⟩ := mem_nhds_iff.mp hs
    have h : point x ∈ {f : Thick X | 0 < f.val U} := by
      change x ∈ point ⁻¹' {f : Thick X | 0 < f.val U}
      rwa [point_preimage]
    exact mem_comap.mpr ⟨_, (open_gt ho 0).mem_nhds h,
      (point_preimage U).le.trans hU⟩
  · intro x y he
    have h := congrArg (fun f : Thick X ↦ f.val {x}) he
    by_contra hn
    simp [point,Ne.symm hn] at h

private def mix (f g : Thick X) (t : I) : Thick X where
  val A := (1 - t.val) * f.val A + t.val * g.val A
  supp := by
    obtain ⟨S,hs,h⟩ := f.supp
    obtain ⟨T,ht,k⟩ := g.supp
    refine ⟨S ∪ T,hs.union ht,fun A B hab ↦ add_le_add ?_ ?_⟩
    · exact mul_le_mul_of_nonneg_left (h A B ((inter_subset_inter_left _ subset_union_left
        |>.trans hab))) (sub_nonneg.mpr t.property.2)
    · exact mul_le_mul_of_nonneg_left (k A B ((inter_subset_inter_left _ subset_union_right
        |>.trans hab))) t.property.1
  compl A := by
    linear_combination (1 - t.val) * f.compl A + t.val * g.compl A

omit [TopologicalSpace X] in
private theorem ext {f g : Thick X} (h : ∀ A, f.val A = g.val A) : f = g := by
  cases f; cases g
  congr
  exact funext h

omit [TopologicalSpace X] in
private theorem mix_zero (f g : Thick X) : mix f g 0 = f := ext fun _ ↦ by simp [mix]

omit [TopologicalSpace X] in
private theorem mix_one (f g : Thick X) : mix f g 1 = g := ext fun _ ↦ by simp [mix]

private theorem continuous_mix (g : Thick X) :
    Continuous (fun p : I × Thick X ↦ mix p.2 g p.1) := by
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨U,hU,a,rfl⟩
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨t,f⟩ (h : a < (1 - t.val) * f.val U + t.val * g.val U)
  let b := f.val U - ((1 - t.val) * f.val U + t.val * g.val U - a) / 2
  have hb : b < f.val U := by dsimp [b]; linarith
  let F (r : I) := (1 - r.val) * b + r.val * g.val U
  have hf : Continuous F := by unfold F; fun_prop
  have ht : a < F t := by
    dsimp [F,b]
    nlinarith [t.property.1]
  filter_upwards [prod_mem_nhds (hf.continuousAt (lt_mem_nhds ht))
    ((open_gt hU b).mem_nhds hb)] with p hp
  exact lt_of_lt_of_le hp.1 (add_le_add_left
    (mul_le_mul_of_nonneg_left (le_of_lt hp.2) (sub_nonneg.mpr p.1.property.2)) _)

private instance [Nonempty X] : ContractibleSpace (Thick X) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨point x, ⟨{
    toContinuousMap := ⟨_,continuous_mix (point x)⟩
    map_zero_left := fun f ↦ mix_zero f _
    map_one_left := fun f ↦ mix_one f _ }⟩⟩

private instance : LocallyPathConnectedSpace (Thick X) := by
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro f U hU hf
  have hb := isTopologicalBasis_of_subbasis
    (show (inferInstance : TopologicalSpace (Thick X)) = generateFrom (subbase X) from rfl)
  obtain ⟨_, ⟨B,hB,rfl⟩,h,hsub⟩ := hb.mem_nhds_iff.mp (hU.mem_nhds hf)
  filter_upwards [hb.mem_nhds ⟨B,hB,rfl⟩ h] with g hg
  let p : Path f g :=
    { toFun := mix f g
      continuous_toFun := (continuous_mix g).comp (continuous_id.prodMk continuous_const)
      source' := mix_zero _ _
      target' := mix_one _ _ }
  refine ⟨p, fun t ↦ hsub (mem_sInter.mpr ?_)⟩
  intro V hv
  have hf' := mem_sInter.mp h V hv
  have hg' := mem_sInter.mp hg V hv
  obtain ⟨W,_,a,rfl⟩ := hB.2 hv
  change a < f.val W at hf'
  change a < g.val W at hg'
  change a < (1 - t.val) * f.val W + t.val * g.val W
  have h1 := mul_le_mul_of_nonneg_left (min_le_left (f.val W) (g.val W))
    (sub_nonneg.mpr t.property.2)
  have h2 := mul_le_mul_of_nonneg_left (min_le_right (f.val W) (g.val W)) t.property.1
  nlinarith [lt_min hf' hg']

private def CountablyT2 (X : Type) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, S.Countable → T2Space S

/-- Separate two finite subsets by opens that are disjoint on the countable set S. -/
private theorem separate {S A B : Set X} [T2Space S] (ha : A.Finite) (hb : B.Finite)
    (has : A ⊆ S) (hbs : B ⊆ S) (hab : Disjoint A B) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ S ∩ U ⊆ Vᶜ := by
  let i : S → X := Subtype.val
  have hk := (ha.preimage (show Set.InjOn i _ from Subtype.val_injective.injOn)).isCompact
  have hl := (hb.preimage (show Set.InjOn i _ from Subtype.val_injective.injOn)).isCompact
  obtain ⟨u,v,hu,hv,hau,hbv,hd⟩ := generalized_tube_lemma hk hl
    (isClosed_diagonal.isOpen_compl) (by
      rintro ⟨x,y⟩ ⟨hx,hy⟩ (hxy : x = y)
      subst y
      exact disjoint_left.mp hab hx hy)
  obtain ⟨U,ho,hu'⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V,hp,hv'⟩ := isOpen_induced_iff.mp hv
  subst u v
  refine ⟨U,V,ho,hp,?_,?_,?_⟩
  · exact fun x hx ↦ @hau ⟨x,has hx⟩ hx
  · exact fun x hx ↦ @hbv ⟨x,hbs hx⟩ hx
  · intro x hx hv
    let y : S := ⟨x,hx.1⟩
    exact hd (a := (y,y)) ⟨hx.2,hv⟩ rfl

private theorem unique (hc : CountablyT2 X) : UniqueSequentialLimitsSpace (Thick X) := by
  have le {u : ℕ → Thick X} {f g : Thick X} (hf : Tendsto u atTop (𝓝 f))
      (hg : Tendsto u atTop (𝓝 g)) (A : Set X) : f.val A ≤ g.val A := by
    obtain ⟨P,hp,hf'⟩ := f.supp
    obtain ⟨Q,hq,hg'⟩ := g.supp
    choose T ht hu using fun n ↦ (u n).supp
    let S := (P ∪ Q) ∪ ⋃ n, T n
    have : T2Space S := hc S ((hp.union hq).countable.union
      (countable_iUnion fun n ↦ (ht n).countable))
    obtain ⟨U,V,ho,hv,hpu,hqv,hd⟩ := separate (S := S) (hp.inter_of_left A)
      (hq.inter_of_left Aᶜ) (by unfold S; grind)
      (by unfold S; grind) (disjoint_left.mpr fun _ hx hy ↦ hy.2 hx.2)
    by_contra! h
    obtain ⟨a,ha,hb⟩ := exists_between h
    have h1 : a < f.val U := hb.trans_le (hf' _ _ hpu)
    have h2 : 1 - a < g.val V := by linarith [g.compl A,hg' _ _ hqv]
    obtain ⟨n,hn,hn'⟩ := ((hf.eventually ((open_gt ho a).eventually_mem h1)).and
      (hg.eventually ((open_gt hv (1-a)).eventually_mem h2))).exists
    have hd' : T n ∩ U ⊆ Vᶜ := fun x hx ↦ hd ⟨Or.inr (mem_iUnion.mpr ⟨n,hx.1⟩),hx.2⟩
    change a < (u n).val U at hn
    change 1 - a < (u n).val V at hn'
    linarith [hu n _ _ hd',(u n).compl V]
  exact ⟨fun hf hg ↦ ext fun A ↦ le_antisymm (le hf hg A) (le hg hf A)⟩

open WithOrigins in
private theorem doubled : CountablyT2 OmegaOnePlusOneDoubledEndpoint := by
  intro S hs
  have : T1Space OmegaOnePlusOneDoubledEndpoint := OmegaOnePlusOneDoubledEndpoint.t1Space
  let P : OmegaOnePlusOneDoubledEndpoint → OnePoint OmegaOne := proj
  let i : OmegaOne → OnePoint OmegaOne := (↑)
  let K := closure (i ⁻¹' (P '' S))
  have hk : IsCompact K := OmegaOne.omegaBounded _ ((hs.image P).preimage
    OnePoint.coe_injective)
  have ho : IsOpen (P ⁻¹' (i '' K)ᶜ) :=
    (hk.image OnePoint.continuous_coe).isClosed.isOpen_compl.preimage continuous_proj
  have iso (x : S) (hx : P x = OnePoint.infty) : IsOpen ({x} : Set S) := by
    obtain ⟨a,j,h⟩ := exists_mk x.val
    have ha : a = OnePoint.infty := by rw [← h] at hx; exact hx
    subst a
    let U : Set OmegaOnePlusOneDoubledEndpoint := P ⁻¹' (i '' K)ᶜ ∩ range (chart j)
    have hu : IsOpen U := ho.inter (isOpen_range_chart j)
    convert hu.preimage (continuous_subtypeVal (p := (· ∈ S))) using 1
    ext y
    constructor
    · rintro (rfl : y = x)
      exact ⟨show P y ∉ i '' K by rw [hx]; exact OnePoint.infty_notMem_image_coe,_,h⟩
    · rintro ⟨hy, b, hb⟩
      have : b = OnePoint.infty := by
        by_contra hn
        obtain ⟨z, hz⟩ := OnePoint.ne_infty_iff_exists.mp hn
        have hz' : i z = P y := by rw [← hb]; exact hz
        exact hy ⟨z,subset_closure ⟨y,y.property,hz'.symm⟩,hz'⟩
      subst b
      exact Subtype.ext (hb.symm.trans h)
  apply t2Space_iff_disjoint_nhds.mpr
  intro x y hxy
  have hc : Continuous (P ∘ (Subtype.val : S → _)) := continuous_proj.comp continuous_subtypeVal
  by_cases he : P x = P y
  · have h : P x = OnePoint.infty := by
      by_contra hn
      obtain ⟨a,j,hx⟩ := exists_mk x.val
      obtain ⟨b,k,hy⟩ := exists_mk y.val
      apply hxy
      apply Subtype.ext
      rw [← hx,← hy] at he ⊢
      rw [← hx] at hn
      exact mk_eq_mk_iff.mpr ⟨he,fun ha ↦ (hn ha).elim⟩
    exact disjoint_of_disjoint_of_mem disjoint_compl_right ((iso x h).mem_nhds rfl)
      (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hxy))
  exact disjoint_of_map (Disjoint.mono (hc.tendsto x) (hc.tendsto y)
    (disjoint_nhds_nhds.mpr he))

private abbrev D := Thick OmegaOnePlusOneDoubledEndpoint

private instance : UniqueSequentialLimitsSpace D := unique doubled

private theorem not_coherent : ¬ CoherentSpace D := by
  intro h
  have : T1Space D := t1Space_of_uniqueSequentialLimitsSpace
  apply OmegaOnePlusOneDoubledEndpoint.not_coherentSpace
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  have he : IsEmbedding (point : OmegaOnePlusOneDoubledEndpoint → D) := embedding
  have hi := h.isCompact_inter _ _ (hk.image he.continuous)
    (SmythPowerdomain.isSaturated_of_t1Space _) (hl.image he.continuous)
    (SmythPowerdomain.isSaturated_of_t1Space _)
  rw [← image_inter he.injective] at hi
  exact he.isInducing.isCompact_iff.mpr hi

private instance : LocallyInjectivelyPathConnectedSpace D :=
  locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

private instance : InjectivelyPathConnectedSpace D
    := injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

open CocompactOrders

private theorem ordinals : CountablyT2 (Co OmegaOne) := by
  intro S hs
  let i : S → OmegaOne := e.symm ∘ Subtype.val
  have hi : Function.Injective i := e.symm.injective.comp Subtype.val_injective
  have hr : (range i).Countable := by
    have : Countable S := hs.to_subtype
    exact countable_range _
  have hc : Continuous i := continuous_iff_continuousAt.mpr fun x ↦
    restore (OmegaOne.omegaBounded _ hr) (continuous_subtypeVal.tendsto x)
  exact t2Space_iff_disjoint_nhds.mpr fun x y h ↦
    disjoint_of_map (Disjoint.mono (hc.tendsto x) (hc.tendsto y)
      (disjoint_nhds_nhds.mpr (hi.ne h)))

private instance : Nonempty (Co OmegaOne) := ⟨e (Classical.arbitrary OmegaOne)⟩

private abbrev O := Thick (Co OmegaOne)

private instance : UniqueSequentialLimitsSpace O := unique ordinals

private instance : LocallyInjectivelyPathConnectedSpace O :=
  locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

private theorem not_filtered : ¬ WellFilteredSpace O := by
  have : T1Space O := t1Space_of_uniqueSequentialLimitsSpace
  exact obstruction (i := point) embedding.injective embedding.continuous

private theorem not_sober : ¬ SoberSpace O := fun _ ↦ not_filtered wellFilteredSpace_of_soberSpace

/-- TBE-OP-8888. Thicken the ordinal compactum with doubled endpoint. -/
public theorem op8888 : Curated100Frontier8888 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

/-- TBE-OP-9175. Convex neighbourhoods are path connected. -/
public theorem op9175 : Curated100Frontier9175 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

/-- TBE-OP-9205. Thicken the cocompact ordinal and contract to a point mass. -/
public theorem op9205 : Curated100Frontier9205 :=
  ⟨O, inferInstance, inferInstance, inferInstance, not_filtered⟩

/-- TBE-OP-9494. Unique sequential limits let us extract arcs from paths. -/
public theorem op9494 : Curated100Frontier9494 :=
  ⟨O, inferInstance, inferInstance, inferInstance, not_filtered⟩

/-- TBE-OP-9569. Sobriety would imply well-filteredness. -/
public theorem op9569 : Curated100Frontier9569 :=
  ⟨O, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9762. The compact sheets still intersect in a noncompact set. -/
public theorem op9762 : Curated100Frontier9762 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

/-- TBE-OP-9869. The embedded ordinal tails are compact with empty intersection. -/
public theorem op9869 : Curated100Frontier9869 :=
  ⟨O, inferInstance, inferInstance, inferInstance, not_filtered⟩

/-- TBE-OP-9938. Interpolation joins any two points. -/
public theorem op9938 : Curated100Frontier9938 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

/-- TBE-OP-10040. Contractibility gives simple connectedness. -/
public theorem op10040 : Curated100Frontier10040 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

/-- TBE-OP-10108. Local arc connectedness and unique sequential limits coexist. -/
public theorem op10108 : Curated100Frontier10108 :=
  ⟨O, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10516. Thicken the doubled endpoint and extract arcs. -/
public theorem op10516 : Curated100Frontier10516 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_coherent⟩

end

end TopologyByExample.OpenProblems.Solutions.ConvexThickening

end _Consolidated_002

-- Source: CorsonFans.lean
section _Consolidated_003

/-!
# Compact fans with the fixed point property

First take all points of a large cube supported on at most one coordinate.
The single-spine fixed point argument from `Spaces/CountableMetricHedgehog.lean`
still applies with the product topology. Next record the height in an extra
coordinate. This adds one limiting spine and gives a compact fan that fails
complete normality.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CorsonFans

open FrontierMined

noncomputable section

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

private abbrev I := unitInterval
private def thin (f : J → ℝ) := {i | f i ≠ 0}.Subsingleton
private def H := {f : J → ℝ | (∀ i, f i ∈ Icc (0 : ℝ) 1) ∧ thin f}

private instance : CompactSpace H := by
  have hc : IsClosed {f : J → ℝ | thin f} := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨i,hi,j,hj,hij⟩ := Set.not_subsingleton_iff.mp hx
    refine ⟨{f | f i ≠ (0 : ℝ)} ∩ {f | f j ≠ (0 : ℝ)},fun y hy h ↦ ?_,
      (isOpen_ne_fun (continuous_apply i) continuous_const).inter
        (isOpen_ne_fun (continuous_apply j) continuous_const),hi,hj⟩
    exact hij (h hy.1 hy.2)
  apply isCompact_iff_compactSpace.mp
  have hk := isCompact_univ_pi (fun _ : J ↦ isCompact_Icc (a := (0 : ℝ)) (b := 1))
  simpa only [Set.mem_pi,H,inter_def,mem_univ,true_implies,mem_ofPred] using hk.inter_right hc

private instance : CorsonCompactSpace H :=
  ⟨inferInstance,inferInstance,J,Subtype.val,IsEmbedding.subtypeVal,
    fun x ↦ Set.Subsingleton.countable x.property.2⟩

private def root : H :=
  ⟨0, fun _ ↦ ⟨le_rfl,zero_le_one⟩, fun _ h ↦ (h rfl).elim⟩

open scoped Classical in
private def arm (i : J) (u : I) : H :=
  ⟨fun j ↦ if j = i then u.val else 0, by
    constructor
    · intro j
      dsimp only
      split
      · exact u.property
      exact ⟨le_rfl,zero_le_one⟩
    apply subsingleton_singleton.anti (t := ({i} : Set J))
    intro j hj
    by_contra he
    exact hj (ite_eq_right he)⟩

private def proj (i : J) (x : H) : I := ⟨x.val i,x.property.1 i⟩

private theorem proj_cont (i : J) : Continuous (proj i) :=
  ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _

private theorem arm_cont (i : J) : Continuous (arm i) := by
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro j
  by_cases h : j = i
  · simpa [arm,Function.comp_def,h] using (continuous_subtypeVal : Continuous (Subtype.val : I → ℝ))
  · simpa [arm,Function.comp_def,h] using (continuous_const : Continuous (fun _ : I ↦ (0 : ℝ)))

@[simp] private theorem arm_zero (i) : arm i 0 = root := by
  ext j
  simp [arm,root]

@[simp] private theorem proj_arm (i t) : proj i (arm i t) = t := by
  ext
  simp [proj,arm]

private theorem recover (x : H) (i) (hi : x.val i ≠ 0) : x = arm i (proj i x) := by
  ext j
  by_cases h : j = i
  · simp [arm,proj,h]
  have : x.val j = 0 := by_contra fun hn ↦ h (x.property.2 hn hi)
  simp [arm,h,this]

private theorem some_coord {x : H} (hx : x ≠ root) : ∃ i, x.val i ≠ 0 := by
  by_contra! h
  exact hx (Subtype.ext (funext h))

private instance : FixedPointProperty H where
  out f hf := by
    by_cases h : f root = root
    · exact ⟨root,h⟩
    obtain ⟨i,hi⟩ := some_coord h
    let g := proj i ∘ f ∘ arm i
    have hg : Continuous g := (proj_cont i).comp (hf.comp (arm_cont i))
    obtain ⟨t,ht⟩ := intermediate_value_univ₂ continuous_id hg
      (a := (0 : I)) (b := 1) bot_le le_top
    change t = proj i (f (arm i t)) at ht
    have ht' : (f (arm i t)).val i ≠ 0 := by
      intro hz
      have hzero : t = 0 := ht.trans (Subtype.ext hz)
      subst t
      exact hi (by simpa using hz)
    exact ⟨arm i t,(recover _ _ ht').trans (congrArg (arm i) ht.symm)⟩

private theorem huge : ¬#H ≤ 2 ^ 𝔠 := by
  have hi : Function.Injective (fun i ↦ arm i 1) := by
    intro i j h
    by_contra he
    have eq := congrArg (fun p : H ↦ p.val i) h
    simp [arm,he] at eq
  exact (large.trans_le (mk_le_of_injective hi)).not_ge

private theorem no_first : ¬FirstCountableTopology H := by
  intro _
  exact huge (CompactHausdorff.arhangelskii_firstCountable_compact_t2.trans (cantor _).le)

private theorem no_ccc : ¬∀ U : Set (Set H), (∀ u ∈ U, IsOpen u ∧ u.Nonempty) →
    U.PairwiseDisjoint id → U.Countable := by
  intro h
  let V (i : J) := {x : H | x.val i ≠ 0}
  have hn (i) : (V i).Nonempty := ⟨arm i 1,by simp [V,arm]⟩
  have hi : Function.Injective V := by
    intro i j e
    obtain ⟨x,hx⟩ := hn i
    exact x.property.2 hx (show x ∈ V j from e ▸ hx)
  have hc : (range V).Countable := by
    refine h _ ?_ ?_
    · rintro _ ⟨i,rfl⟩
      exact ⟨isOpen_ne_fun ((continuous_apply _).comp continuous_subtypeVal)
        continuous_const,hn i⟩
    · rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ h
      exact disjoint_left.mpr fun x hi hj ↦ h (congrArg V (x.property.2 hi hj))
  exact not_countable_univ
    ((hc.preimage hi).mono fun i _ ↦ (show V i ∈ range V from mem_range_self i))


private instance : LocallyPathConnectedSpace H where
  path_connected_basis x := by
    constructor
    intro U
    constructor
    · intro hu
      obtain ⟨V,hv,hs⟩ := (mem_nhds_subtype H x U).mp hu
      let S := {i | x.val i ≠ 0}
      let O := ⋂ i ∈ S, {z : J → ℝ | z i ≠ 0}
      have ho : O ∈ 𝓝 x.val := by
        have hf : S.Finite := Set.Subsingleton.finite x.property.2
        exact (hf.isOpen_biInter (fun i _ ↦
          isOpen_ne_fun (continuous_apply i) continuous_const)).mem_nhds
          (mem_iInter₂.mpr fun _ hi ↦ hi)
      obtain ⟨B,⟨hb,hc⟩,ht⟩ := (LocallyConvexSpace.convex_basis (𝕜 := ℝ) x.val).mem_iff.mp
        (inter_mem hv ho)
      have hx : x.val ∈ B := mem_of_mem_nhds hb
      refine ⟨Subtype.val ⁻¹' B,⟨continuous_subtypeVal.continuousAt.preimage_mem_nhds hb,?_⟩,
        fun z hz ↦ hs (ht hz).1⟩
      rw [IsInducing.subtypeVal.isPathConnected_iff,Subtype.image_preimage_val]
      suffices h : StarConvex ℝ x.val (H ∩ B) from h.isPathConnected ⟨x.property,hx⟩
      rintro y ⟨hy,hyb⟩ a b ha hb hab
      refine ⟨⟨fun i ↦ (convex_Icc (0 : ℝ) 1) (x.property.1 i) (hy.1 i) ha hb hab,?_⟩,
        hc hx hyb ha hb hab⟩
      apply Set.Subsingleton.anti hy.2
      intro i hi
      by_contra he
      have hxi : x.val i = 0 := by
        by_contra hn
        exact he (mem_iInter₂.mp (ht hyb).2 i hn)
      exact hi (by simp [hxi,show y i = 0 from not_not.mp he])
    · rintro ⟨B,⟨hb,_⟩,hs⟩
      exact Filter.mem_of_superset hb hs

private instance : LocallyInjectivelyPathConnectedSpace H :=
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- TBE-OP-7586. The compact fan is not metrizable. -/
public theorem op7586 : Curated100Frontier7586 :=
  ⟨H,inferInstance,inferInstance,inferInstance,fun _ ↦ no_first inferInstance⟩

/-- TBE-OP-8312. There are more than two to the continuum many endpoints. -/
public theorem op8312 : Curated100Frontier8312 :=
  ⟨H,inferInstance,inferInstance,inferInstance,huge⟩

/-- TBE-OP-8464. Perfect normality would force first countability. -/
public theorem op8464 : Curated100Frontier8464 :=
  ⟨H,inferInstance,inferInstance,inferInstance,fun _ ↦
    no_first firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace⟩

/-- TBE-OP-8764. The weight exceeds the continuum. -/
public theorem op8764 : Curated100Frontier8764 :=
  ⟨H,inferInstance,inferInstance,inferInstance,fun _ ↦
    huge CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum⟩

/-- TBE-OP-8842. The punctured spines are disjoint open sets. -/
public theorem op8842 : Curated100Frontier8842 :=
  ⟨H,inferInstance,inferInstance,inferInstance,no_ccc⟩

/-- TBE-OP-8843. First countability fails at the centre. -/
public theorem op8843 : Curated100Frontier8843 :=
  ⟨H,inferInstance,inferInstance,inferInstance,no_first⟩

/-- TBE-OP-10687. Small neighbourhoods are star convex. -/
public theorem op10687 : Curated100Frontier10687 :=
  ⟨H,inferInstance,inferInstance,inferInstance,huge⟩

/-- TBE-OP-10771. The fan is locally connected. -/
public theorem op10771 : Curated100Frontier10771 :=
  ⟨H,inferInstance,inferInstance,inferInstance,huge⟩


/-! ### Retaining the limiting spine -/

private def C := {p : I × H | ∀ i, proj i p.2 = 0 ∨ proj i p.2 = p.1}

private instance : CompactSpace C := by
  have hc : IsClosed C := by
    have he : C = ⋂ i, ({p : I × H | proj i p.2 = 0} ∪ {p | proj i p.2 = p.1}) := by
      ext p
      simp only [C,mem_iInter,mem_union,mem_ofPred]
    rw [he]
    exact isClosed_iInter fun i ↦
      (isClosed_eq ((proj_cont i).comp continuous_snd) continuous_const).union
        (isClosed_eq ((proj_cont i).comp continuous_snd) continuous_fst)
  exact isCompact_iff_compactSpace.mp hc.isCompact

private def code (z : C) : Option J → ℝ
  | none => z.val.1.val
  | some i => z.val.2.val i

private instance : CorsonCompactSpace C := by
  refine ⟨inferInstance,inferInstance,Option J,code,?_,?_⟩
  · have hc : Continuous code := by
      apply continuous_pi
      rintro (_|i)
      · exact continuous_subtypeVal.comp continuous_subtypeVal.fst
      exact (continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal.snd)
    refine (hc.isClosedEmbedding ?_).isEmbedding
    exact fun _ _ h ↦ Subtype.ext (Prod.ext (Subtype.ext (congrFun h none))
      (Subtype.ext (funext fun i ↦ congrFun h (some i))))
  intro z
  have hs : {i | z.val.2.val i ≠ 0}.Countable :=
    Set.Subsingleton.countable z.val.2.property.2
  apply ((hs.image some).insert none).mono
  rintro (_|i) hi
  · exact mem_insert _ _
  exact mem_insert_of_mem _ (mem_image_of_mem some (show z.val.2.val i ≠ 0 from hi))

private def axis (t : I) : C := ⟨(t,root),fun _ ↦ Or.inl rfl⟩

private def side (i : J) (t : I) : C :=
  ⟨(t,arm i t),fun j ↦ by
    by_cases h : j = i
    · subst j
      exact Or.inr (proj_arm _ _)
    exact Or.inl (Subtype.ext (ite_eq_right h))⟩

private theorem axis_cont : Continuous axis :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem side_cont (i : J) : Continuous (side i) :=
  (continuous_id.prodMk (arm_cont i)).subtype_mk _

private theorem side_zero (i : J) : side i 0 = axis 0 := by
  exact Subtype.ext (Prod.ext rfl (arm_zero i))

private theorem recover_side {z : C} {i : J} (hi : z.val.2.val i ≠ 0) :
    z = side i (proj i z.val.2) := by
  have he := (z.property i).resolve_left (fun h ↦ hi (congrArg Subtype.val h))
  exact Subtype.ext (Prod.ext he.symm (recover _ _ hi))

private theorem side_fixed {f : C → C} (hf : Continuous f) {i : J}
    (hi : (f (axis 0)).val.2.val i ≠ 0) : ∃ z, f z = z := by
  let g := fun t ↦ proj i (f (side i t)).val.2
  have hg : Continuous g := (proj_cont i).comp
    ((continuous_subtypeVal.comp (hf.comp (side_cont i))).snd)
  obtain ⟨t,ht⟩ := intermediate_value_univ₂ continuous_id hg
    (a := (0 : I)) (b := 1) bot_le le_top
  change t = proj i (f (side i t)).val.2 at ht
  have ht' : (f (side i t)).val.2.val i ≠ 0 := by
    intro hz
    have hzero : t = 0 := ht.trans (Subtype.ext hz)
    subst t
    rw [side_zero] at hz
    exact hi hz
  exact ⟨side i t,(recover_side ht').trans (congrArg (side i) ht.symm)⟩

/-- If the vertex maps to the limiting spine, follow that spine to the
first fixed height. A change of spine before then would force a return
to height zero and hence an earlier fixed height. -/
private theorem axis_fixed {f : C → C} (hf : Continuous f)
    (h : (f (axis 0)).val.2 = root) : ∃ z, f z = z := by
  let g := fun t ↦ (f (axis t)).val.1
  have hg : Continuous g := (continuous_subtypeVal.comp (hf.comp axis_cont)).fst
  have hn : {t | t = g t}.Nonempty :=
    intermediate_value_univ₂ continuous_id hg (a := (0 : I)) (b := 1) bot_le le_top
  obtain ⟨t,ht,hle⟩ := (isClosed_eq continuous_id hg).isCompact.exists_isLeast hn
  change t = g t at ht
  refine ⟨axis t,Subtype.ext (Prod.ext ht.symm ?_)⟩
  change (f (axis t)).val.2 = root
  by_contra hne
  obtain ⟨i,hi⟩ := some_coord hne
  have he : proj i (f (axis t)).val.2 = g t :=
    ((f (axis t)).property i).resolve_left (fun h ↦ hi (congrArg Subtype.val h))
  let q := fun u ↦ (f (axis u)).val.2.val i
  have hq : Continuous q := (continuous_apply i).comp
    (continuous_subtypeVal.comp (continuous_subtypeVal.comp (hf.comp axis_cont)).snd)
  have hq0 : q 0 = 0 := by simp [q,h,root]
  have hqt : q t = (g t).val := congrArg Subtype.val he
  let w := fun u ↦ (g u).val - 2 * q u
  have hw : Continuous w := (continuous_subtypeVal.comp hg).sub (continuous_const.mul hq)
  have hsign : (0 : ℝ) ∈ Icc (w t) (w 0) := by
    dsimp only [w]
    rw [hq0,hqt]
    constructor <;> linarith [(g t).property.1,(g 0).property.1]
  obtain ⟨u,hu,hu'⟩ := intermediate_value_Icc' (show 0 ≤ t from bot_le) hw.continuousOn hsign
  have hz : g u = 0 := by
    change (g u).val - 2 * q u = 0 at hu'
    apply Subtype.ext
    change (g u).val = 0
    rcases (f (axis u)).property i with hu0|hu0
    · have h' : q u = 0 := congrArg Subtype.val hu0
      linarith
    · have h' : q u = (g u).val := congrArg Subtype.val hu0
      linarith
  obtain ⟨v,hv,hv'⟩ := isPreconnected_Icc.intermediate_value₂
    (left_mem_Icc.mpr hu.1) (right_mem_Icc.mpr hu.1)
    continuousOn_id hg.continuousOn bot_le (hz.le.trans hu.1)
  have htu : t ≤ u := (hle (show v = g v from hv')).trans hv.2
  obtain rfl := le_antisymm htu hu.2
  exact hi (show q t = 0 by rw [hqt,hz]; rfl)

private instance : FixedPointProperty C where
  out f hf := by
    by_cases h : (f (axis 0)).val.2 = root
    · exact axis_fixed hf h
    obtain ⟨i,hi⟩ := some_coord h
    exact side_fixed hf hi


private theorem limit_arm (t : I) :
    Tendsto (fun i ↦ arm i t) cofinite (𝓝 root) := by
  apply tendsto_subtype_rng.mpr
  refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [(finite_singleton j).compl_mem_cofinite] with i hi
  exact (ite_eq_right (show j ≠ i from fun h ↦ hi h.symm)).symm

/-- The limiting spine and the set of opposite endpoints give a deleted
plank. A neighbourhood of each point on the limiting spine contains the
corresponding points of all but finitely many of the other spines. -/
private theorem no_cn : ¬CompletelyNormalSpace C := by
  intro h
  obtain ⟨u,_,hu,ht⟩ := exists_seq_strictMono_tendsto' (show (0 : I) < 1 from zero_lt_one)
  let L := range (fun i : J ↦ side i 1)
  let R := range (fun n : ℕ ↦ axis (u n))
  have h₁ : Disjoint (closure L) R := by
    refine disjoint_left.mpr ?_
    rintro _ hz ⟨n,rfl⟩
    have he : closure L ⊆ {z : C | z.val.1 = 1} :=
      closure_minimal (by rintro _ ⟨_,rfl⟩; rfl)
        (isClosed_eq continuous_subtypeVal.fst continuous_const)
    exact (hu n).2.ne (he hz)
  have h₂ : Disjoint L (closure R) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨i,rfl⟩ hz
    have he : closure R ⊆ {z : C | z.val.2 = root} :=
      closure_minimal (by rintro _ ⟨_,rfl⟩; rfl)
        (isClosed_eq continuous_subtypeVal.snd continuous_const)
    have h' : arm i 1 = root := he hz
    have eq := congrArg (fun z : H ↦ z.val i) h'
    simp [arm,root] at eq
  obtain ⟨U,hu,V,hv,hd⟩ := Filter.disjoint_iff.mp (h.completely_normal h₁ h₂)
  have hc (n : ℕ) : {i | side i (u n) ∉ V}.Countable := by
    have ht' : Tendsto (fun i ↦ side i (u n)) cofinite (𝓝 (axis (u n))) :=
      tendsto_subtype_rng.mpr (tendsto_const_nhds.prodMk_nhds (limit_arm _))
    exact (mem_cofinite.mp (ht' (mem_nhdsSet_iff_forall.mp hv _ ⟨n,rfl⟩))).countable
  refine not_countable_univ ((countable_iUnion hc).mono ?_)
  intro i _
  obtain ⟨n,hn⟩ := (((side_cont i).continuousAt.tendsto.comp ht).eventually
    (mem_nhdsSet_iff_forall.mp hu _ ⟨i,rfl⟩)).exists
  exact mem_iUnion.mpr ⟨n,fun h ↦ disjoint_left.mp hd hn h⟩

private theorem no_hp : ¬HereditarilyParacompactSpace C := by
  intro h
  apply no_cn
  exact CompletelyNormalSpace.of_forall_normalSpace fun s ↦ by
    have := h.out s
    infer_instance

/-- TBE-OP-9032. The limiting spine obstructs hereditary paracompactness. -/
public theorem op9032 : Curated100Frontier9032 :=
  ⟨C,inferInstance,inferInstance,inferInstance,no_hp⟩

/-- TBE-OP-9259. The fan contains the deleted plank obstruction. -/
public theorem op9259 : Curated100Frontier9259 :=
  ⟨C,inferInstance,inferInstance,inferInstance,no_cn⟩

end

end TopologyByExample.OpenProblems.Solutions.CorsonFans

end _Consolidated_003

-- Source: CuratedContentWitnesses1.lean
section _Consolidated_004

/-!
# Content witnesses for nine open problems

Each theorem exhibits an existing library space as a witness to one open problem, with every
required property taken from a declaration already in the library:

* the ultrafilter discrete extension `ℕ ⊔ ω₁` witnesses TBE-OP-8912 (not countably paracompact),
  and TBE-OP-10085 (not hereditarily separable);
* the preimage of the diagonal sequence line in `βD` witnesses TBE-OP-10533 (not countably
  paracompact), TBE-OP-10177 (not countably paracompact) and TBE-OP-10166 (not paracompact);
* the suspension of the real projective plane witnesses TBE-OP-11019 and TBE-OP-11020 (not
  aspherical);
* the Klein bottle witnesses TBE-OP-10870 and TBE-OP-10766 (non-abelian fundamental group).

This file was written by Claude (Anthropic's AI model) working under the direction of Lucas
Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedContentWitnesses1

open Set Filter Topology TopologicalSpace

/-! ### The ultrafilter discrete extension -/

/-- The ultrafilter discrete extension is not countable extent. -/
private theorem ufde_not_countableExtent :
    ¬(∀ s : Set TopologyByExample.UltrafilterDiscreteExtension, ¬ s.Countable →
      ∃ x, AccPt x (𝓟 s)) :=
  mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr
    (ne_of_gt (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one
      TopologyByExample.Cardinals.Standard.ultraDiscrete_extent))

/-- The ultrafilter discrete extension is not countably paracompact. -/
private theorem ufde_not_countablyParacompact :
    ¬CountablyParacompactSpace TopologyByExample.UltrafilterDiscreteExtension := by
  intro h
  have := h
  have hcc : CountablyCompactSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
  exact ufde_not_countableExtent
    (TopologyByExample.countableExtent_of_limitPointCompact
      (TopologyByExample.limitPointCompact_of_countablyCompactSpace
        (X := TopologyByExample.UltrafilterDiscreteExtension)))

/-- The ultrafilter discrete extension is not hereditarily separable. -/
private theorem ufde_not_hereditarilySeparable :
    ¬HereditarilySeparableSpace TopologyByExample.UltrafilterDiscreteExtension := fun h => by
  have := h
  exact ufde_not_countableExtent
    TopologyByExample.SizeTwoGapResolutions.countableExtent_of_hereditarilySeparable

/-- `TBE-OP-8912`: the ultrafilter discrete extension is countable dense homogeneous, separable and
not countably paracompact. -/
theorem curated100Frontier8912 : OpenProblems.FrontierMined.Curated100Frontier8912 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace,
    TopologyByExample.UltrafilterDiscreteExtension.separableSpace,
    ufde_not_countablyParacompact⟩

/-- `TBE-OP-10085`: the ultrafilter discrete extension is countable dense homogeneous, separable and
not hereditarily separable. -/
theorem curated100Frontier10085 : OpenProblems.FrontierMined.Curated100Frontier10085 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace,
    TopologyByExample.UltrafilterDiscreteExtension.separableSpace,
    ufde_not_hereditarilySeparable⟩

/-! ### The preimage of the diagonal sequence line in `βD` -/

/-- The sequence-line preimage is locally relatively compact. -/
private theorem seq_locallyRelativelyCompact :
    TopologyByExample.LocallyRelativelyCompactSpace
      TopologyByExample.SequenceLinePreimageInBetaD := by
  have := TopologyByExample.SequenceLinePreimageInBetaD.locallyCompactSpace
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hU, hxU, hc⟩ :=
    exists_isOpen_superset_and_isCompact_closure (isCompact_singleton (x := x))
  exact ⟨U, hU, hxU rfl, hc⟩

/-- The sequence-line preimage is sequentially discrete. -/
private theorem seq_sequentiallyDiscrete :
    TopologyByExample.SequentiallyDiscreteSpace
      TopologyByExample.SequenceLinePreimageInBetaD := by
  have := TopologyByExample.SequenceLinePreimageInBetaD.extremallyDisconnected
  exact TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected

/-- The sequence-line preimage is not countably paracompact. -/
private theorem seq_not_countablyParacompact :
    ¬CountablyParacompactSpace TopologyByExample.SequenceLinePreimageInBetaD := fun h => by
  have := h
  exact TopologyByExample.SequenceLinePreimageInBetaD.not_countablyMetacompactSpace inferInstance

/-- The sequence-line preimage is not paracompact. -/
private theorem seq_not_paracompact :
    ¬ParacompactSpace TopologyByExample.SequenceLinePreimageInBetaD := fun h => by
  have := h
  exact seq_not_countablyParacompact inferInstance

/-- `TBE-OP-10533`: the sequence-line preimage is extremally disconnected, locally relatively
compact and not countably paracompact. -/
theorem curated100Frontier10533 : OpenProblems.FrontierMined.Curated100Frontier10533 :=
  ⟨TopologyByExample.SequenceLinePreimageInBetaD, inferInstance,
    TopologyByExample.SequenceLinePreimageInBetaD.extremallyDisconnected,
    seq_locallyRelativelyCompact, seq_not_countablyParacompact⟩

/-- `TBE-OP-10177`: the sequence-line preimage is locally relatively compact, sequentially discrete
and not countably paracompact. -/
theorem curated100Frontier10177 : OpenProblems.FrontierMined.Curated100Frontier10177 :=
  ⟨TopologyByExample.SequenceLinePreimageInBetaD, inferInstance,
    seq_locallyRelativelyCompact, seq_sequentiallyDiscrete, seq_not_countablyParacompact⟩

/-- `TBE-OP-10166`: the sequence-line preimage is extremally disconnected, locally relatively
compact and not paracompact. -/
theorem curated100Frontier10166 : OpenProblems.FrontierMined.Curated100Frontier10166 :=
  ⟨TopologyByExample.SequenceLinePreimageInBetaD, inferInstance,
    TopologyByExample.SequenceLinePreimageInBetaD.extremallyDisconnected,
    seq_locallyRelativelyCompact, seq_not_paracompact⟩

/-! ### The suspension of the real projective plane -/

/-- The suspended projective plane has the fixed-point property. -/
private theorem suspendedPlane_fixedPointProperty :
    FixedPointProperty TopologyByExample.SuspendedPlane := by
  have := TopologyByExample.SuspendedPlane.cwComplexSpace
  have := TopologyByExample.SuspendedPlane.compact
  have := TopologyByExample.SuspendedPlane.rational
  exact TopologyByExample.CWComplexes.cw_compact_rationallyAcyclic_fixedPointProperty

/-- The suspended projective plane is not aspherical. -/
private theorem suspendedPlane_not_aspherical :
    ¬TopologyByExample.AsphericalSpace TopologyByExample.SuspendedPlane := fun ha => by
  have := ha
  have := TopologyByExample.SuspendedPlane.cwComplexSpace
  have := TopologyByExample.SuspendedPlane.compact
  have := TopologyByExample.SuspendedPlane.connected
  have := TopologyByExample.SuspendedPlane.simply
  have : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.CWComplexes.simplyConnected_abelianFundamentalGroup
  exact TopologyByExample.SuspendedPlane.torsion
    TopologyByExample.CWComplexes.cw_abelian_aspherical_torsionFreeHomology

/-- `TBE-OP-11019`: the suspended projective plane has the fixed-point property, is simply
connected and is not aspherical. -/
theorem curated100Frontier11019 : OpenProblems.FrontierMined.Curated100Frontier11019 :=
  ⟨TopologyByExample.SuspendedPlane, inferInstance, suspendedPlane_fixedPointProperty,
    TopologyByExample.SuspendedPlane.simply, suspendedPlane_not_aspherical⟩

/-- `TBE-OP-11020`: the suspended projective plane has the fixed-point property, a torsion-free
fundamental group and is not aspherical. -/
theorem curated100Frontier11020 : OpenProblems.FrontierMined.Curated100Frontier11020 :=
  ⟨TopologyByExample.SuspendedPlane, inferInstance, suspendedPlane_fixedPointProperty,
    (by have := TopologyByExample.SuspendedPlane.simply
        exact TopologyByExample.CWComplexes.simplyConnected_torsionFreeFundamentalGroup),
    suspendedPlane_not_aspherical⟩

/-! ### The Klein bottle -/

/-- `TBE-OP-10870`: the Klein bottle is countable dense homogeneous, hereditarily separable and has
non-abelian fundamental group. -/
theorem curated100Frontier10870 : OpenProblems.FrontierMined.Curated100Frontier10870 := by
  have := TopologyByExample.KleinBottleCDH.secondCountableTopology
  exact ⟨TopologyByExample.KleinBottle, inferInstance,
    TopologyByExample.KleinBottleCDH.countableDenseHomogeneousSpace,
    TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable,
    TopologyByExample.KleinBottle.not_abelianFundamentalGroupSpace⟩

/-- `TBE-OP-10766`: the Klein bottle is countable dense homogeneous, second countable and has
non-abelian fundamental group. -/
theorem curated100Frontier10766 : OpenProblems.FrontierMined.Curated100Frontier10766 := by
  have := TopologyByExample.KleinBottleCDH.secondCountableTopology
  exact ⟨TopologyByExample.KleinBottle, inferInstance,
    TopologyByExample.KleinBottleCDH.countableDenseHomogeneousSpace,
    inferInstance,
    TopologyByExample.KleinBottle.not_abelianFundamentalGroupSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedContentWitnesses1

end
end _Consolidated_004

-- Source: CuratedRefutations/CountablePSpaces.lean
section _Consolidated_005

/-!
# Countable P-spaces are Alexandrov-discrete

In a countable P-space every intersection of open sets is a countable intersection, hence open:
the space is Alexandrov-discrete. Every point then has a smallest open neighbourhood, which is
compact and path connected. So a countable P-space is first countable (hence Fréchet–Urysohn,
sequential and second countable), locally compact (hence core compact and, being σ-compact,
weakly locally compact), and locally path connected (hence locally connected). This answers the
following questions of the catalogue negatively, with no set-theoretic hypothesis: TBE-OP-7959
(not Fréchet–Urysohn), 8053 (not second countable), 8135 (not σ-compact and weakly locally
compact), 8200 (not locally compact), 8279 (not sequential), 8302 (not locally connected), 8356
(not locally path connected) and 8537 (not core compact).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedRefutations.CountablePSpaces

open FrontierMined

/-- TBE-OP-7959. A countable P-space is Fréchet–Urysohn. -/
theorem disproved7959 : ¬ Curated100Frontier7959 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8053. A countable P-space is second countable. -/
theorem disproved8053 : ¬ Curated100Frontier8053 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8135. A countable P-space is σ-compact and weakly locally compact. -/
theorem disproved8135 : ¬ Curated100Frontier8135 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h ⟨sigmaCompactSpace_of_countable, weaklyLocallyCompactSpace_of_locallyCompactSpace⟩

/-- TBE-OP-8200. A countable P-space is locally compact. -/
theorem disproved8200 : ¬ Curated100Frontier8200 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8279. A countable P-space is sequential. -/
theorem disproved8279 : ¬ Curated100Frontier8279 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8302. A countable P-space is locally connected. -/
theorem disproved8302 : ¬ Curated100Frontier8302 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8356. A countable P-space is locally path connected. -/
theorem disproved8356 : ¬ Curated100Frontier8356 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8537. A countable P-space is core compact. -/
theorem disproved8537 : ¬ Curated100Frontier8537 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h coreCompactSpace_of_locallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.CuratedRefutations.CountablePSpaces

end
end _Consolidated_005

-- Source: CuratedRefutations/LinearlyOrderable.lean
section _Consolidated_006

/-!
# Linearly ordered spaces: sequential discreteness and total separation

A sequentially discrete linearly ordered space is a P-space, hence zero-dimensional, totally
separated and (being `T₁`) anticompact. An extremally disconnected Hausdorff space and an
anticompact `T₁` space are sequentially discrete, so both hypotheses lead to the same
conclusions for linearly ordered spaces.

A totally disconnected linearly ordered space is totally separated, and so is a linearly ordered
space that is meagre in itself. A connected space that is totally disconnected has at most one
point, and a nonempty such space has an isolated point and is therefore not meagre in itself.
So a connected linearly ordered space (for instance a contractible or simply connected one, or one
with the fixed-point property) is of the second category.

This answers the following questions of the catalogue negatively, with no set-theoretic
hypothesis: TBE-OP-8116, 8330 (extremally disconnected linearly ordered spaces); 8315, 8327,
8375, 8588, 9372 (anticompact linearly ordered spaces); 8385 (sequentially discrete linearly
ordered spaces); 10469, 7611, 7626, 7917 (linearly ordered spaces of the first category); 10603,
10860 (scattered or totally disconnected linearly ordered spaces).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedRefutations.LinearlyOrderable

open FrontierMined

/-! ### Sequentially discrete linearly ordered spaces -/

/-- TBE-OP-8330. An extremally disconnected linearly ordered space is a P-space. -/
theorem disproved8330 : ¬ Curated100Frontier8330 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := X)
  exact h SequentiallyDiscreteSpace.pSpace_of_orderTopology

/-- TBE-OP-8116. An extremally disconnected linearly ordered space is anticompact. -/
theorem disproved8116 : ¬ Curated100Frontier8116 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := X)
  have := SequentiallyDiscreteSpace.pSpace_of_orderTopology (X := X)
  exact h anticompactSpace_of_pSpace_of_t1Space

/-- TBE-OP-9372. An anticompact linearly ordered space is a P-space. -/
theorem disproved9372 : ¬ Curated100Frontier9372 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  exact h SequentiallyDiscreteSpace.pSpace_of_orderTopology

/-- TBE-OP-8588. An anticompact linearly ordered space is zero-dimensional. -/
theorem disproved8588 : ¬ Curated100Frontier8588 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  exact h SequentiallyDiscreteSpace.zeroDimensionalSpace_of_orderTopology

/-- TBE-OP-8375. An anticompact linearly ordered space is totally separated. -/
theorem disproved8375 : ¬ Curated100Frontier8375 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  exact h SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology

/-- TBE-OP-8327. An anticompact linearly ordered space is totally disconnected. -/
theorem disproved8327 : ¬ Curated100Frontier8327 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

/-- TBE-OP-8315. An anticompact linearly ordered space has a countable dispersion set. -/
theorem disproved8315 : ¬ Curated100Frontier8315 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, h⟩
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := X)
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

/-- TBE-OP-8385. A sequentially discrete linearly ordered space has a countable dispersion set. -/
theorem disproved8385 : ¬ Curated100Frontier8385 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

/-! ### Total separation and category -/

/-- TBE-OP-10860. A totally disconnected linearly ordered space is totally separated. -/
theorem disproved10860 : ¬ Curated100Frontier10860 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h totallySeparatedSpace_of_orderTopology

/-- TBE-OP-10603. A scattered linearly ordered space is totally separated. -/
theorem disproved10603 : ¬ Curated100Frontier10603 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h totallySeparatedSpace_of_orderTopology

/-- TBE-OP-10469. A linearly ordered space of the first category has a countable dispersion
set. -/
theorem disproved10469 : ¬ Curated100Frontier10469 := by
  rintro ⟨X, _, ⟨o, ho⟩, h, hm⟩
  have := totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm)
  exact h inferInstance

/-- TBE-OP-7611. A contractible linearly ordered space is of the second category. -/
theorem disproved7611 : ¬ Curated100Frontier7611 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, hm⟩
  have := PolishSpaces.nonempty_of_contractible (X := X)
  have := PolishSpaces.contractible_pathPreconnected (X := X)
  exact hm not_isMeagre_univ_of_preconnectedSpace

/-- TBE-OP-7626. A simply connected linearly ordered space is of the second category. -/
theorem disproved7626 : ¬ Curated100Frontier7626 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, hm⟩
  have := CWComplexes.simplyConnected_connected (X := X)
  exact hm not_isMeagre_univ_of_preconnectedSpace

/-- TBE-OP-7917. A linearly ordered space with the fixed-point property is of the second
category. -/
theorem disproved7917 : ¬ Curated100Frontier7917 := by
  rintro ⟨X, _, _, ⟨o, ho⟩, hm⟩
  have := PolishSpaces.nonempty_of_fixedPointProperty (X := X)
  have := PolishSpaces.fixedPointProperty_preconnected (X := X)
  exact hm not_isMeagre_univ_of_preconnectedSpace

end TopologyByExample.OpenProblems.Solutions.CuratedRefutations.LinearlyOrderable

end
end _Consolidated_006

-- Source: CuratedWitnesses/DenseOpenRigidCardinalTree.lean
section _Consolidated_007

/-!
# Witnesses from the rigid cardinal tree with its dense open topology

Retopologise the rigid labelled tree so that its open sets are the dense open sets together with
the empty set. The resulting space is rigid, hyperconnected, $T_1$, anticompact and sequentially
discrete, but it is neither Lindelöf nor sober and its weight exceeds `𝔠`.

A hyperconnected space is strongly connected and preconnected. A sequentially discrete space is
totally path disconnected; since the space is not Lindelöf it has more than one point, so it is
not path connected, and therefore (being preconnected) not locally path connected. A rigid
homogeneous space has at most one point, so the space is not homogeneous. An anticompact space is
well filtered and a $T_1$ space is a d-space.

These facts settle TBE-OP-8997, 9801, 9804, 10050, 10113, 10347, 10472, 10857 and 10892 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.DenseOpenRigidCardinalTree

open FrontierMined TopologyByExample.Spaces

/-- The rigid cardinal tree with its dense open topology, as a carrier for the witnesses below. -/
abbrev X : Type := DenseTree.Y

private theorem not_subsingleton : ¬Subsingleton X := fun _ =>
  DenseTree.not_lindelofSpace inferInstance

private theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace X := fun _ =>
  not_subsingleton TotallyPathDisconnectedSpace.subsingleton

private theorem not_homogeneousSpace : ¬HomogeneousSpace X := fun _ =>
  not_subsingleton PolishSpaces.homogeneous_rigid_subsingleton

/-- TBE-OP-10050: a rigid strongly connected space that is not path connected. -/
theorem op10050 : Curated100Frontier10050 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_pathPreconnectedSpace⟩

/-- TBE-OP-10113: a rigid well-filtered space that is not sober. -/
theorem op10113 : Curated100Frontier10113 :=
  ⟨X, inferInstance, inferInstance, anticompact_wellFilteredSpace, DenseTree.not_soberSpace⟩

/-- TBE-OP-10347: a sequentially discrete strongly connected space of weight greater than `𝔠`. -/
theorem op10347 : Curated100Frontier10347 :=
  ⟨X, inferInstance, inferInstance, inferInstance, DenseTree.not_weightAtMostContinuum⟩

/-- TBE-OP-10472: a hyperconnected sequentially discrete space that is not homogeneous. -/
theorem op10472 : Curated100Frontier10472 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_homogeneousSpace⟩

/-- TBE-OP-10857: a hyperconnected rigid space that is not locally path connected. -/
theorem op10857 : Curated100Frontier10857 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ =>
    not_pathPreconnectedSpace pathPreconnectedSpace_of_locallyPathConnectedSpace⟩

/-- TBE-OP-10892: a hyperconnected totally path disconnected space that is not homogeneous. -/
theorem op10892 : Curated100Frontier10892 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_homogeneousSpace⟩

/-- TBE-OP-8997: a rigid d-space that is not sober. -/
theorem op8997 : Curated100Frontier8997 :=
  ⟨X, inferInstance, dSpace_of_t1Space, inferInstance, DenseTree.not_soberSpace⟩

/-- TBE-OP-9801: a hyperconnected rigid space that is not path connected. -/
theorem op9801 : Curated100Frontier9801 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_pathPreconnectedSpace⟩

/-- TBE-OP-9804: a strongly connected totally path disconnected space of weight greater
than `𝔠`. -/
theorem op9804 : Curated100Frontier9804 :=
  ⟨X, inferInstance, inferInstance, inferInstance, DenseTree.not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.DenseOpenRigidCardinalTree

end
end _Consolidated_007

-- Source: CuratedWitnesses/FragaRodriguesGroup.lean
section _Consolidated_008

/-!
# Witnesses from the Fraga–Rodrigues countably compact group

The Fraga–Rodrigues group is a Hausdorff countably compact topological group with no nontrivial
convergent sequence, in which some countable set has noncompact closure. A $T_1$ space without
nontrivial convergent sequences is sequentially discrete. If the group were radial it would be a
P-space, and a countably compact $T_1$ P-space is finite, hence compact, so every closure would
be compact. Hence the group is not radial.

These facts settle TBE-OP-10419 and 10814 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.FragaRodriguesGroup

open FrontierMined TopologyByExample.Spaces.FragaRodriguesWallace

/-- The Fraga–Rodrigues countably compact group, as a carrier for the witnesses below. -/
abbrev X : Type := FragaRodriguesGroup

attribute [local instance] group_t2Space group_countablyCompactSpace

private theorem sequentiallyDiscrete : SequentiallyDiscreteSpace X :=
  CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    group_not_hasNontrivialConvergentSequence

private theorem not_radialSpace : ¬RadialSpace X := fun _ => by
  have := sequentiallyDiscrete
  have : PSpace X := SequentiallyDiscreteSpace.pSpace_of_radialSpace
  have : Finite X := PSpace.finite_of_countablyCompactSpace
  exact group_not_omegaBounded fun _ _ => isClosed_closure.isCompact

/-- TBE-OP-10419: a space admitting a topological group structure, with no nontrivial convergent
sequence, that is not radial. -/
theorem op10419 : Curated100Frontier10419 :=
  ⟨X, inferInstance, group_admitsTopologicalGroupStructure,
    group_not_hasNontrivialConvergentSequence, not_radialSpace⟩

/-- TBE-OP-10814: a sequentially discrete space admitting a topological group structure that is
not radial. -/
theorem op10814 : Curated100Frontier10814 :=
  ⟨X, inferInstance, group_admitsTopologicalGroupStructure, sequentiallyDiscrete, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.FragaRodriguesGroup

end
end _Consolidated_008

-- Source: CuratedWitnesses/HomogeneousCellularityAlephOne.lean
section _Consolidated_009

/-!
# Witnesses from a compact homogeneous space of cellularity `ℵ₁`

The homogeneous compact Hausdorff space `HomogeneousCellularityAlephOne` has an uncountable family
of pairwise disjoint nonempty open sets, so it fails the countable chain condition. Being compact
it is countably compact, pseudocompact, `σ`-compact and weakly locally compact.

These facts settle TBE-OP-8821, 8822, 8908, 8985 and 9082 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.HomogeneousCellularityAlephOne

open FrontierMined TopologyByExample.HomogeneousCellularity

/-- The compact homogeneous space of cellularity `ℵ₁`, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne

/-- TBE-OP-8821: a countably compact homogeneous space without the countable chain condition. -/
theorem op8821 : Curated100Frontier8821 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-8822: a homogeneous `σ`-compact space without the countable chain condition. -/
theorem op8822 : Curated100Frontier8822 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-8908: a compact homogeneous space without the countable chain condition. -/
theorem op8908 : Curated100Frontier8908 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-8985: a homogeneous pseudocompact space without the countable chain condition. -/
theorem op8985 : Curated100Frontier8985 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-9082: a homogeneous `σ`-locally compact space without the countable chain
condition. -/
theorem op9082 : Curated100Frontier9082 :=
  ⟨X, inferInstance, inferInstance,
    sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace,
    HomogeneousCellularityAlephOne.not_ccc⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.HomogeneousCellularityAlephOne

end
end _Consolidated_009

-- Source: CuratedWitnesses/PuncturedLargeRigidDyadicContinuum.lean
section _Consolidated_010

/-!
# Witnesses from the punctured large rigid dyadic continuum

The punctured large rigid dyadic continuum is a locally compact Hausdorff space that is arc
connected and locally arc connected, but not countably metacompact. A weakly locally compact
$KC$ space is locally relatively compact, and a countably paracompact space is countably
metacompact.

These facts settle TBE-OP-9199, 9466 and 9725 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace
  TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.PuncturedLargeRigidDyadicContinuum

open FrontierMined TopologyByExample.RigidCubeQuotient.Puncture

/-- The punctured large rigid dyadic continuum, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.RigidCubeQuotient.Puncture.X

attribute [local instance] locallyCompactSpace locallyInjectivelyPathConnectedSpace

private theorem locallyRelativelyCompact : LocallyRelativelyCompactSpace X :=
  have := weaklyLocallyCompactSpace_of_locallyCompactSpace (X := X)
  have := kcSpace_of_t2Space (X := X)
  SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc

private theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace X := fun _ =>
  not_countablyMetacompactSpace inferInstance

/-- TBE-OP-9199: a locally arc connected, locally relatively compact space that is not countably
paracompact. -/
theorem op9199 : Curated100Frontier9199 :=
  ⟨X, inferInstance, (haveI
      := locallyInjectivelyPathConnectedSpace; .of_locallyInjectivelyPathConnectedSpace),
      locallyRelativelyCompact,
    not_countablyParacompactSpace⟩

/-- TBE-OP-9466: an arc connected, locally relatively compact space that is not countably
paracompact. -/
theorem op9466 : Curated100Frontier9466 :=
  ⟨X, inferInstance, (haveI := injectivelyPathConnectedSpace; .of_injectivelyPathConnectedSpace),
      locallyRelativelyCompact,
      not_countablyParacompactSpace⟩

/-- TBE-OP-9725: a locally connected, locally relatively compact space that is not countably
paracompact. -/
theorem op9725 : Curated100Frontier9725 :=
  ⟨X, inferInstance, inferInstance, locallyRelativelyCompact, not_countablyParacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.PuncturedLargeRigidDyadicContinuum

end

end _Consolidated_010

-- Source: CuratedWitnesses/RigidOrderedTree.lean
section _Consolidated_011

/-!
# Witnesses from the rigid ordered tree

The rigid ordered tree is rigid and linearly orderable, hence radial, but it is not countably
tight. A sequential space is countably tight and a first-countable space is sequential, so the
tree is neither sequential nor first-countable.

These facts settle TBE-OP-8832 and 8920 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.RigidOrderedTree

open FrontierMined TopologyByExample.Spaces

/-- The rigid ordered tree, as a carrier for the witnesses below. -/
abbrev X : Type := OrderedTree.X

private theorem radialSpace : RadialSpace X :=
  CompactHausdorff.linearlyOrderable_radial OrderedTree.linearlyOrderable

private theorem not_sequentialSpace : ¬SequentialSpace X := fun _ =>
  OrderedTree.not_countablyTightSpace CompactHausdorff.sequential_countablyTight

/-- TBE-OP-8832: a radial rigid space that is not first-countable. -/
theorem op8832 : Curated100Frontier8832 :=
  ⟨X, inferInstance, radialSpace, inferInstance, fun _ => not_sequentialSpace inferInstance⟩

/-- TBE-OP-8920: a radial rigid space that is not sequential. -/
theorem op8920 : Curated100Frontier8920 :=
  ⟨X, inferInstance, radialSpace, inferInstance, not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.RigidOrderedTree

end
end _Consolidated_011

-- Source: CuratedWitnesses/UltrafilterDiscreteExtension.lean
section _Consolidated_012

/-!
# Witnesses from the ultrafilter discrete extension by `ω₁`

Fix a free ultrafilter `F` on `ℕ` and topologise `ℕ ⊔ ω₁` by declaring a nonempty set open when
its trace on `ℕ` lies in `F`. The space is $T_1$, hyperconnected, locally connected, biconnected,
separable and countable dense homogeneous, but neither Hausdorff nor Lindelöf.

Every separation property that together with $T_1$ forces the Hausdorff property therefore fails.
A separable fully $T_4$ or metacompact space is Lindelöf, and so is a separable space with a
$\sigma$-locally finite base; a first-countable locally connected biconnected $T_1$ space is
trivial, as is a hyperconnected sober $T_1$ space; and a semiregular extremally disconnected
$T_0$ space is zero-dimensional and hence Hausdorff.

These facts settle in ZFC the twenty-two problems listed below, each asking for a separable
countable dense homogeneous space without a given property.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.UltrafilterDiscreteExtension

open FrontierMined TopologyByExample.UltrafilterDiscreteExtension TopologicalSpace

/-- The ultrafilter discrete extension by `ω₁`, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.UltrafilterDiscreteExtension

attribute [local instance] separableSpace locallyConnectedSpace biconnectedSpace

private theorem not_of_t2 {P : Prop} (h : P → T2Space X) : ¬P := fun hP => not_t2Space (h hP)

private theorem not_of_lindelof {P : Prop} (h : P → LindelofSpace X) : ¬P := fun hP =>
  not_lindelofSpace (h hP)

private theorem not_fullyT4Space : ¬FullyT4Space X :=
  not_of_lindelof fun _ => lindelofSpace_of_separableSpace_of_fullyT4Space

private theorem not_metacompactSpace : ¬MetacompactSpace X :=
  not_of_lindelof fun _ => lindelofSpace_of_separableSpace_of_metacompactSpace

private theorem not_paracompactSpace : ¬ParacompactSpace X :=
  fun _ => not_metacompactSpace inferInstance

/-- The common shape of the problems below: a separable countable dense homogeneous space without
the property `P`. -/
private theorem witness {P : Prop} (h : ¬P) :
    CountableDenseHomogeneousSpace X ∧ SeparableSpace X ∧ ¬P :=
  ⟨countableDenseHomogeneousSpace, separableSpace, h⟩

/-- TBE-OP-7135: a separable countable dense homogeneous space that is not completely regular. -/
theorem op7135 : Curated100Frontier7135 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7141: a separable countable dense homogeneous space that is not regular. -/
theorem op7141 : Curated100Frontier7141 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7213: a separable countable dense homogeneous space that is not metrizable. -/
theorem op7213 : Curated100Frontier7213 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7220: a separable countable dense homogeneous space that is not fully normal. -/
theorem op7220 : Curated100Frontier7220 :=
  ⟨X, inferInstance, witness fun h => not_fullyT4Space h.1⟩

/-- TBE-OP-7226: a separable countable dense homogeneous space that is not perfectly normal. -/
theorem op7226 : Curated100Frontier7226 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7393: a separable countable dense homogeneous space that is not functionally
Hausdorff. -/
theorem op7393 : Curated100Frontier7393 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7401: a separable countable dense homogeneous space that is not Urysohn. -/
theorem op7401 : Curated100Frontier7401 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7406: a separable countable dense homogeneous space that is not Hausdorff. -/
theorem op7406 : Curated100Frontier7406 :=
  ⟨X, inferInstance, witness not_t2Space⟩

/-- TBE-OP-7592: a separable countable dense homogeneous space that is not realcompact. -/
theorem op7592 : Curated100Frontier7592 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7632: a separable countable dense homogeneous space that is not submetrizable. -/
theorem op7632 : Curated100Frontier7632 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-7977: a separable countable dense homogeneous space without a `σ`-locally finite
base. -/
theorem op7977 : Curated100Frontier7977 :=
  ⟨X, inferInstance, witness <| not_of_lindelof fun _ =>
    have := secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc
      (countableChainCondition_of_separableSpace (X := X))
    inferInstance⟩

/-- TBE-OP-8154: a separable countable dense homogeneous space that is not fully `T₄`. -/
theorem op8154 : Curated100Frontier8154 :=
  ⟨X, inferInstance, witness not_fullyT4Space⟩

/-- TBE-OP-8254: a separable countable dense homogeneous space that is not sober. -/
theorem op8254 : Curated100Frontier8254 :=
  ⟨X, inferInstance, witness fun _ => not_subsingleton subsingleton_of_hyperconnected_t1_sober⟩

/-- TBE-OP-8357: a separable countable dense homogeneous space that is not hereditarily
paracompact. -/
theorem op8357 : Curated100Frontier8357 :=
  ⟨X, inferInstance, witness fun _ =>
    not_paracompactSpace CompactHausdorff.hereditarilyParacompact_paracompact⟩

/-- TBE-OP-8406: a separable countable dense homogeneous space that is not paracompact. -/
theorem op8406 : Curated100Frontier8406 :=
  ⟨X, inferInstance, witness not_paracompactSpace⟩

/-- TBE-OP-8856: a separable countable dense homogeneous space that is not first-countable. -/
theorem op8856 : Curated100Frontier8856 :=
  ⟨X, inferInstance, witness fun _ =>
    not_subsingleton subsingleton_of_firstCountable_locallyConnected_t1_biconnected⟩

/-- TBE-OP-8914: a separable countable dense homogeneous space that is not metacompact. -/
theorem op8914 : Curated100Frontier8914 :=
  ⟨X, inferInstance, witness not_metacompactSpace⟩

/-- TBE-OP-9061: a separable countable dense homogeneous space that is not Lindelöf. -/
theorem op9061 : Curated100Frontier9061 :=
  ⟨X, inferInstance, witness not_lindelofSpace⟩

/-- TBE-OP-9328: a separable countable dense homogeneous space that is not semiregular. -/
theorem op9328 : Curated100Frontier9328 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ =>
    have : ExtremallyDisconnected X := extremallyDisconnected_of_preirreducibleSpace
    have := zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace (X := X)
    inferInstance⟩

/-- TBE-OP-9347: a separable countable dense homogeneous space that is not completely normal. -/
theorem op9347 : Curated100Frontier9347 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-9645: a separable countable dense homogeneous space that is not normal. -/
theorem op9645 : Curated100Frontier9645 :=
  ⟨X, inferInstance, witness <| not_of_t2 fun _ => inferInstance⟩

/-- TBE-OP-9683: a separable countable dense homogeneous space that is not hereditarily
Lindelöf. -/
theorem op9683 : Curated100Frontier9683 :=
  ⟨X, inferInstance, witness <| not_of_lindelof fun _ => inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.UltrafilterDiscreteExtension

end
end _Consolidated_012

-- Source: CuratedWitnesses/UniformUltrafilterOmegaOne.lean
section _Consolidated_013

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
end _Consolidated_013

-- Source: Dijkstra.lean
section _Consolidated_014

/-!
# A metrizable dispersion point space without the fixed point property

We adapt the construction in Jan J. Dijkstra, *An explosion point space
without the fixed point property*, Topology and its Applications 153
(2006), 2948–2951, doi:10.1016/j.topol.2006.01.013.

The height space is the graph of all iterates of a triangular wave in
the reciprocal variable. Its only possible separation boundaries occur
at a countable set of heights. The oscillations preclude isolated
boundary points, so the height space is connected.

Take a family of these spaces parametrized by Baire space, with all
origins identified. The wave acts on heights, and the labels shift
towards zero near the origin. A diagonal selection meets every closed
set projecting onto continuum many labels. We allow countable label
fibers, which suffice for total disconnectedness away from the origin.

Two further constructions use this dispersion point space. Deleting sets supported
on countably many heights gives a sequentially discrete refinement. Taking
copies indexed by the rationals sharing the origin gives a meagre metric example.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.Dijkstra

open FrontierMined

noncomputable section

private def wave (x : ℝ) := |2 * Int.fract x⁻¹ - 1|

private theorem wave_zero : wave 0 = 1 := by simp [wave]
private theorem wave_one : wave 1 = 1 := by simp [wave]

private theorem wave_cont {x : ℝ} (hx : x ≠ 0) : ContinuousAt wave x := by
  have hc : Continuous (fun t : ℝ ↦ |2 * Int.fract t - 1|) :=
    ContinuousOn.comp_fract'' (f := fun t : ℝ ↦ |2 * t - 1|) (by fun_prop) (by norm_num)
  exact hc.continuousAt.comp (continuousAt_inv₀ hx)

private theorem countable_preimage {S : Set ℝ} (hs : S.Countable) :
    (wave ⁻¹' S).Countable := by
  let key (x : ℝ) := (wave x, ⌊x⁻¹⌋, decide (2 * Int.fract x⁻¹ - 1 < 0))
  have hi : Injective key := by
    intro x y he
    simp only [key, Prod.mk.injEq, decide_eq_decide] at he
    obtain ⟨ha, hb, hc⟩ := he
    unfold wave at ha
    have hw : Int.fract x⁻¹ = Int.fract y⁻¹ := by
      by_cases h : 2 * Int.fract x⁻¹ - 1 < 0
      · rw [abs_of_neg h, abs_of_neg (hc.mp h)] at ha
        linarith
      · rw [abs_of_nonneg (not_lt.mp h), abs_of_nonneg (not_lt.mp (mt hc.mpr h))] at ha
        linarith
    apply inv_injective
    rw [← Int.floor_add_fract x⁻¹, ← Int.floor_add_fract y⁻¹, hb, hw]
  refine ((hs.prod (countable_univ (α := ℤ × Bool))).preimage hi).mono ?_
  exact fun _ hx ↦ ⟨hx, trivial⟩

private def orbit (x : ℝ) (n : ℕ) := wave^[n] x

private theorem orbit_succ (x : ℝ) (n : ℕ) : orbit x (n + 1) = wave (orbit x n) :=
  iterate_succ_apply' _ _ _

private theorem orbit_tail {x : ℝ} {n : ℕ} (hn : orbit x n = 1) :
    ∀ m ≥ n, orbit x m = 1 := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => exact hn
  | succ m _ ih => rw [orbit_succ, ih, wave_one]

private theorem countable_bad : {x | ∃ n, orbit x n = 0}.Countable := by
  have hc (n : ℕ) : {x | orbit x n = 0}.Countable := by
    induction n with
    | zero => exact countable_singleton 0
    | succ n ih => exact countable_preimage ih
  simp_rw [ofPred_exists]
  exact countable_iUnion hc

private def good (n : ℕ) := {x | ∀ i < n, orbit x i ≠ 0}

private theorem orbit_cont (n : ℕ) : IsOpen (good n) ∧
    ∀ x ∈ good n, ContinuousAt (fun t ↦ orbit t n) x := by
  induction n with
  | zero => exact ⟨by simp [good], fun _ _ ↦ continuousAt_id⟩
  | succ n ih =>
    have hg {x : ℝ} (h : x ∈ good (n + 1)) : x ∈ good n :=
      fun i hi ↦ h _ (Nat.lt_succ_of_lt hi)
    constructor
    · refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      filter_upwards [ih.1.mem_nhds (hg hx),
        (ih.2 _ (hg hx)).eventually_ne (hx n (Nat.lt_succ_self _))] with y hy hn i hi
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | h
      · exact hn
      · exact hy _ h
    · intro x hx
      simp_rw [orbit_succ]
      exact (wave_cont (hx _ (Nat.lt_succ_self _))).comp (f := fun t ↦ orbit t n) (ih.2 x (hg hx))

private theorem crest (x : ℝ) (hx : x ≠ 0) : ∃ u ∈ uIcc 0 x, u ≠ 0 ∧ wave u = 1 := by
  obtain ⟨n, hn⟩ := exists_nat_gt |x|⁻¹
  have hn' : (0 : ℝ) < n := lt_trans (by positivity) hn
  have hu : (n : ℝ)⁻¹ < |x| := (inv_lt_comm₀ hn' (abs_pos.mpr hx)).mpr hn
  rcases hx.lt_or_gt with h | h
  · rw [abs_of_neg h] at hu
    refine ⟨-(n : ℝ)⁻¹, ?_, neg_ne_zero.mpr (by positivity), ?_⟩
    · rw [uIcc_of_ge h.le]
      constructor <;> linarith [inv_pos.mpr hn']
    · simp [wave, Int.fract_neg_eq_zero.mpr (Int.fract_natCast n : Int.fract (n : ℝ) = 0)]
  · rw [abs_of_pos h] at hu
    refine ⟨(n : ℝ)⁻¹, ?_, by positivity, ?_⟩
    · rw [uIcc_of_le h.le]
      exact ⟨(inv_pos.mpr hn').le, hu.le⟩
    · simp [wave]

private theorem recover {t : ℝ} {U : Set (ℕ → ℝ)} (ho : IsOpen U) (ht : orbit t ∈ U) :
    ∃ N ∈ 𝓝 t, ∀ b ∈ N, ∃ z ∈ uIcc t b, orbit z ∈ U ∧ (b ≠ t → z ≠ t) := by
  by_cases hbad : ∃ n, orbit t n = 0
  · obtain ⟨m, hm⟩ := hbad
    have htD : t ∈ good m := by
      intro i hi he
      have h := orbit_tail (x := t) (n := i + 1) (by rw [orbit_succ, he, wave_zero]) m hi
      exact zero_ne_one (hm.symm.trans h)
    let cut (z : ℝ) (n : ℕ) := if n ≤ m then orbit z n else 1
    have hcut : ContinuousAt cut t := by
      rw [continuousAt_pi]
      intro n
      by_cases h : n ≤ m
      · simp only [cut, ite_eq_left h]
        exact (orbit_cont n).2 _ fun i hi ↦ htD i (hi.trans_le h)
      · simp only [cut, ite_eq_right h]
        exact continuousAt_const
    have heq (z : ℝ) (hz : wave (orbit z m) = 1) : cut z = orbit z := by
      funext n
      unfold cut
      split
      · rfl
      · exact (orbit_tail (x := z) (n := m + 1) (by rw [orbit_succ, hz]) n (by omega)).symm
    have hu : cut ⁻¹' U ∈ 𝓝 t :=
      hcut (ho.mem_nhds (by rw [heq t (by rw [hm, wave_zero])]; exact ht))
    obtain ⟨a, c, hac, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      (inter_mem hu ((orbit_cont m).1.mem_nhds htD))
    refine ⟨Ioo a c, Ioo_mem_nhds hac.1 hac.2, ?_⟩
    intro b hb
    have hs := (ordConnected_Ioo (a := a) (b := c)).uIcc_subset hac hb
    have hz (z : ℝ) (h : z ∈ uIcc t b) (hw : wave (orbit z m) = 1) : orbit z ∈ U :=
      heq z hw ▸ (show cut z ∈ U from (hsub (hs h)).1)
    by_cases h : orbit b m = 0
    · exact ⟨b, right_mem_uIcc, hz b right_mem_uIcc (by rw [h, wave_zero]), id⟩
    have hc : ContinuousOn (fun z ↦ orbit z m) (uIcc t b) :=
      fun z h ↦ ((orbit_cont m).2 _ (hsub (hs h)).2).continuousWithinAt
    have him := isPreconnected_iff_ordConnected.mp (isPreconnected_uIcc.image _ hc)
    have h₀ : 0 ∈ (fun z ↦ orbit z m) '' uIcc t b := ⟨t, left_mem_uIcc, hm⟩
    obtain ⟨u, hu, hne, hw⟩ := crest _ h
    obtain ⟨z, hzt, he⟩ := him.uIcc_subset h₀ (mem_image_of_mem _ right_mem_uIcc) hu
    change orbit z m = u at he
    rw [← he] at hw
    exact ⟨z, hzt, hz z hzt hw, fun _ e ↦ hne (he.symm.trans (e ▸ hm))⟩
  · have hc : ContinuousAt orbit t := continuousAt_pi.mpr fun n ↦
      (orbit_cont n).2 _ fun i _ h ↦ hbad ⟨i, h⟩
    exact ⟨_, hc (ho.mem_nhds ht), fun b hb ↦ ⟨b, right_mem_uIcc, hb, id⟩⟩

private theorem boundary_acc {U V : Set (ℕ → ℝ)} (hu : IsOpen U)
    (hcov : range orbit ⊆ U ∪ V) (hd : ¬(range orbit ∩ (U ∩ V)).Nonempty)
    {t : ℝ} (ht : orbit t ∈ U) (htv : t ∈ closure (orbit ⁻¹' V)) :
    AccPt t (𝓟 (closure (orbit ⁻¹' U) ∩ closure (orbit ⁻¹' V))) := by
  obtain ⟨N, hn, hr⟩ := recover hu ht
  refine accPt_iff_nhds.mpr fun W hw ↦ ?_
  obtain ⟨a, c, hac, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (inter_mem hn hw)
  obtain ⟨b, hb, hbv⟩ := mem_closure_iff.mp htv _ isOpen_Ioo hac
  have hbt : b ≠ t := by
    rintro rfl
    exact hd ⟨_, mem_range_self _, ht, hbv⟩
  obtain ⟨z, hz, hzu, hzt⟩ := hr b (hs hb).1
  have hsub : uIcc z b ⊆ uIcc t b := uIcc_subset_uIcc hz right_mem_uIcc
  have hcov' : uIcc z b ⊆ closure (orbit ⁻¹' U) ∪ closure (orbit ⁻¹' V) :=
    fun x _ ↦ (hcov (mem_range_self x)).imp (fun h ↦ subset_closure h) (fun h ↦ subset_closure h)
  obtain ⟨y, hy, hf⟩ := isPreconnected_closed_iff.mp isPreconnected_uIcc _ _
    isClosed_closure isClosed_closure hcov'
    ⟨z, left_mem_uIcc, subset_closure hzu⟩ ⟨b, right_mem_uIcc, subset_closure hbv⟩
  refine ⟨y, ⟨(hs (ordConnected_Ioo.uIcc_subset hac hb (hsub hy))).2, hf⟩, ?_⟩
  have hne := hzt hbt
  rw [mem_uIcc] at hz hy
  grind only

private theorem height_connected : IsPreconnected (range orbit) := by
  rintro U V hu hv hcov ⟨_, ⟨x, rfl⟩, hx⟩ ⟨_, ⟨y, rfl⟩, hy⟩
  by_contra hd
  let F := closure (orbit ⁻¹' U) ∩ closure (orbit ⁻¹' V)
  have hF : F.Nonempty := by
    obtain ⟨z, _, hz⟩ := isPreconnected_closed_iff.mp (isPreconnected_univ (α := ℝ))
      (closure (orbit ⁻¹' U)) (closure (orbit ⁻¹' V)) isClosed_closure isClosed_closure
      (fun t _ ↦ (hcov (mem_range_self t)).imp (fun h ↦ subset_closure h)
        (fun h ↦ subset_closure h))
      ⟨x, trivial, subset_closure hx⟩ ⟨y, trivial, subset_closure hy⟩
    exact ⟨z, hz⟩
  have hc : F.Countable := by
    refine countable_bad.mono ?_
    intro t ht
    by_contra h
    have hcont : ContinuousAt orbit t := continuousAt_pi.mpr fun n ↦
      (orbit_cont n).2 _ fun i _ he ↦ h ⟨i, he⟩
    rcases hcov (mem_range_self t) with htu | htv
    · obtain ⟨W, hs, ho, hw⟩ := mem_nhds_iff.mp (hcont (hu.mem_nhds htu))
      obtain ⟨b, hb, hbv⟩ := mem_closure_iff.mp ht.2 W ho hw
      exact hd ⟨_, mem_range_self b, hs hb, hbv⟩
    · obtain ⟨W, hs, ho, hw⟩ := mem_nhds_iff.mp (hcont (hv.mem_nhds htv))
      obtain ⟨b, hb, hbu⟩ := mem_closure_iff.mp ht.1 W ho hw
      exact hd ⟨_, mem_range_self b, hbu, hs hb⟩
  have hp : Perfect F := by
    refine ⟨isClosed_closure.inter isClosed_closure, fun t ht ↦ ?_⟩
    rcases hcov (mem_range_self t) with htu | htv
    · exact boundary_acc hu hcov hd htu ht.2
    · rw [show F = _ from inter_comm (closure (orbit ⁻¹' U)) (closure (orbit ⁻¹' V))]
      exact boundary_acc hv (by rwa [union_comm]) (by rwa [inter_comm V U]) htv ht.1
  obtain ⟨f, hf, _, hi⟩ := hp.exists_nat_bool_injection hF
  have hh := (hc.mono hf).preimage hi
  rw [preimage_range] at hh
  have : Countable (ℕ → Bool) := countable_univ_iff.mp hh
  have hm : #(ℕ → Bool) ≤ ℵ₀ := mk_le_aleph0
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0] at hm
  exact aleph0_lt_continuum.not_ge hm


private abbrev P := ℕ → ℕ

private structure Cone where
  p : P
  t : ℝ
  zero : t = 0 → p = 0

private def point (p : P) (t : ℝ) : Cone :=
  ⟨if t = 0 then 0 else p, t, fun e ↦ by simp [e]⟩

private def tip := point 0 0

private theorem at_zero (p : P) : point p 0 = tip := by simp [point, tip]

private theorem point_eq (x : Cone) : point x.p x.t = x := by
  cases x with
  | mk p t h =>
    by_cases he : t = 0
    · simp [point, he, h he]
    · simp [point, he]

private def bit (x : Cone) (i n : ℕ) : ℝ := if x.p i = n then x.t else 0

private theorem bit_point (p : P) (t : ℝ) (i n : ℕ) :
    bit (point p t) i n = if p i = n then t else 0 := by
  by_cases ht : t = 0 <;> simp [point, bit, ht]

private def code (x : Cone) : (ℕ → ℝ) × (ℕ → ℕ → ℝ) := (orbit x.t, bit x)

private instance : TopologicalSpace Cone := induced code inferInstance

private theorem emb : IsEmbedding code := by
  refine ⟨⟨rfl⟩, ?_⟩
  intro x y he
  have ht : x.t = y.t := congrFun (congrArg Prod.fst he) 0
  have hp : x.p = y.p := by
    by_cases hz : y.t = 0
    · exact (x.zero (ht.trans hz)).trans (y.zero hz).symm
    funext i
    by_contra hn
    have h : bit x i (y.p i) = bit y i (y.p i) :=
      congrFun (congrFun (congrArg Prod.snd he) i) _
    simp [bit, hn] at h
    exact hz h.symm
  exact (point_eq x).symm.trans (by rw [hp, ht, point_eq])

private instance : SecondCountableTopology Cone := emb.secondCountableTopology
private instance : MetrizableSpace Cone := emb.metrizableSpace

private theorem cont_orbit (k : ℕ) : Continuous (fun x : Cone ↦ orbit x.t k) :=
  (continuous_apply _).comp emb.continuous.fst

private theorem cont_t : Continuous Cone.t := cont_orbit 0

private theorem cont_bit (i n : ℕ) : Continuous (fun x ↦ bit x i n) :=
  (continuous_apply n).comp ((continuous_apply i).comp emb.continuous.snd)

private theorem label_stable {x : Cone} (h : x.t ≠ 0) (i : ℕ) :
    ∀ᶠ y in 𝓝 x, y.p i = x.p i := by
  filter_upwards [(cont_bit i (x.p i)).continuousAt.eventually_ne
    (show bit x i (x.p i) ≠ 0 by simpa [bit])] with y hy
  by_contra hn
  exact hy (by simp [bit, hn])

private theorem point_cont (t : ℝ) : Continuous (fun p ↦ point p t) := by
  apply emb.isInducing.continuous_iff.mpr
  apply Continuous.prodMk (continuous_const (y := orbit t))
  rw [continuous_pi_iff]
  intro i
  rw [continuous_pi_iff]
  intro n
  change Continuous (fun p ↦ bit (point p t) i n)
  simp_rw [bit_point]
  exact (continuous_of_discreteTopology (f := fun k : ℕ ↦ if k = n then t else 0)).comp
    (continuous_apply i)

private theorem ray (p : P) : IsPreconnected (range (point p)) := by
  let f (s : ℕ → ℝ) := (s, fun i n ↦ if p i = n then s 0 else 0)
  have hc : Continuous f := by
    refine continuous_id.prodMk (continuous_pi fun i ↦ continuous_pi fun n ↦ ?_)
    by_cases he : p i = n <;> simp [he, continuous_apply, continuous_const]
  have he : code '' range (point p) = f '' range orbit := by
    rw [← range_comp, ← range_comp]
    congr 1
    funext x
    apply Prod.ext
    · rfl
    · funext i n
      exact bit_point p x i n
  apply emb.isInducing.isPreconnected_image.mp
  rw [he]
  exact height_connected.image _ hc.continuousOn

private def band (t : ℝ) : ℕ := ⌊t⁻¹ + 1 / 2⌋.natAbs

private theorem band_stable {t : ℝ} (h : t ≠ 0) (hw : wave t ≠ 0) :
    ∀ᶠ s in 𝓝 t, band s = band t := by
  let a := t⁻¹ + 1 / 2
  have ha : (⌊a⌋ : ℝ) < a := by
    apply lt_of_le_of_ne (Int.floor_le _)
    intro e
    have he : t⁻¹ = (⌊a⌋ : ℝ) + (-1 / 2 : ℝ) := by dsimp [a] at e ⊢; linarith
    apply hw
    unfold wave
    rw [he, Int.fract_intCast_add, Int.fract]
    norm_num
  have hc : ContinuousAt (fun s : ℝ ↦ s⁻¹ + 1 / 2) t := (continuousAt_inv₀ h).add continuousAt_const
  filter_upwards [hc (Ioo_mem_nhds ha (Int.lt_floor_add_one a))] with s hs
  exact congrArg Int.natAbs (Int.floor_eq_iff.mpr ⟨hs.1.le, hs.2⟩)

private theorem band_large (i : ℕ) :
    ∀ᶠ t in 𝓝 (0 : ℝ), t ≠ 0 → i < band t := by
  filter_upwards [Metric.ball_mem_nhds (0 : ℝ) (show 0 < ((i : ℝ) + 2)⁻¹ by positivity)]
    with t ht h
  rw [Metric.mem_ball, Real.dist_eq, sub_zero] at ht
  have hu := (lt_inv_comm₀ (abs_pos.mpr h) (show 0 < (i : ℝ) + 2 by positivity)).mp ht
  rw [← abs_inv] at hu
  by_contra! hn
  let k := ⌊t⁻¹ + 1 / 2⌋
  have hki : |(k : ℝ)| ≤ (i : ℝ) := by
    have hk : |k| ≤ (i : ℤ) := by
      rw [← Int.natCast_natAbs]
      exact_mod_cast hn
    exact_mod_cast hk
  have hl : (k : ℝ) ≤ t⁻¹ + 1 / 2 := Int.floor_le _
  have hg : t⁻¹ + 1 / 2 < (k : ℝ) + 1 := Int.lt_floor_add_one _
  rw [abs_le] at hki
  rcases lt_abs.mp hu with h' | h' <;> linarith

private def shift (k : ℕ) (p : P) (i : ℕ) := if i < k then 0 else p i + 1

private def move (x : Cone) : Cone :=
  point (if x.t = 0 then 0 else shift (band x.t) x.p) (wave x.t)

private theorem move_ne (x : Cone) : move x ≠ x := by
  intro h
  have he : wave x.t = x.t := congrArg Cone.t h
  by_cases ht : x.t = 0
  · rw [ht, wave_zero] at he
    exact one_ne_zero he
  have hp := congrFun (congrArg Cone.p h) (band x.t)
  simp [move, point, shift, he, ht] at hp


private theorem cont_wave : Continuous (fun x : Cone ↦ wave x.t) := cont_orbit 1

private theorem move_bit (i n : ℕ) : Continuous (fun x ↦ bit (move x) i n) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hw : wave x.t = 0
  · have hu : Tendsto (fun y : Cone ↦ wave y.t) (𝓝 x) (𝓝 0) := hw ▸ cont_wave.continuousAt
    have hx : bit (move x) i n = 0 := by simp [move, bit_point, hw]
    rw [ContinuousAt, hx]
    refine squeeze_zero' (Eventually.of_forall fun y ↦ ?_)
      (Eventually.of_forall fun y ↦ ?_) hu
    · rw [move, bit_point]
      split_ifs <;> first | exact abs_nonneg _ | exact le_rfl
    · rw [move, bit_point]
      split_ifs <;> first | exact abs_nonneg _ | exact le_rfl
  let target (z : Cone) := if z.t = 0 then (0 : P) else shift (band z.t) z.p
  have hs : ∀ᶠ y in 𝓝 x, target y i = target x i := by
    by_cases ht : x.t = 0
    · have hh : ∀ᶠ t in 𝓝 x.t, t ≠ 0 → i < band t := ht.symm ▸ band_large i
      filter_upwards [cont_t.continuousAt.eventually hh] with y hy
      by_cases h : y.t = 0
      · simp [target, ht, h]
      · simp [target, ht, h, shift, hy h]
    · filter_upwards [label_stable ht i, cont_t.continuousAt.eventually_ne ht,
        cont_t.continuousAt.eventually (band_stable ht hw)] with y hy hn hb
      simp [target, hn, ht, shift, hb, hy]
  have hc : Continuous (fun y : Cone ↦ if target x i = n then wave y.t else 0) := by
    split <;> first | exact cont_wave | exact continuous_const
  refine hc.continuousAt.congr_of_eventuallyEq ?_
  filter_upwards [hs] with y hy
  change bit (point (target y) (wave y.t)) _ _ = _
  rw [bit_point, hy]

private theorem move_cont : Continuous move := by
  apply emb.isInducing.continuous_iff.mpr
  change Continuous (fun x ↦ (orbit (wave x.t), bit (move x)))
  exact (continuous_pi fun n ↦ (cont_orbit (n + 1))).prodMk
    (continuous_pi fun i ↦ continuous_pi (move_bit i))


private theorem labels_size : #P = 𝔠 := by
  rw [show #P = #(ℕ → ℕ) from rfl, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]

private theorem open_labels {U : Set P} (ho : IsOpen U) {p : P} (hp : p ∈ U) :
    𝔠 ≤ #U := by
  classical
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho p hp
  obtain ⟨m, hm⟩ := s.finite_toSet.bddAbove
  let f (q : P) (i : ℕ) := if i ≤ m then p i else q (i - (m+1))
  have hf (q : P) : f q ∈ U := by
    apply hs
    intro i hi
    simpa [f, hm hi] using (hu i hi).2
  have hi : Injective (fun q ↦ (⟨f q, hf q⟩ : U)) := by
    intro q r h
    funext i
    have he : f q (i + (m+1)) = f r (i + (m+1)) := congrFun (congrArg Subtype.val h) _
    simpa [f, show ¬i + (m+1) ≤ m by omega] using he
  exact labels_size ▸ mk_le_of_injective hi

private abbrev Test := {F : Set Cone // IsClosed F ∧ #(Cone.p '' F) = 𝔠}

private theorem tests_size : #Test ≤ 𝔠 := by
  let f (F : Test) := {U : countableBasis Cone | U.val ⊆ F.valᶜ}
  have hsub (F G : Test) (h : f F = f G) : F.valᶜ ⊆ G.valᶜ := by
    intro x hx
    obtain ⟨U, hu, hxU, hU⟩ := (isBasis_countableBasis Cone).exists_subset_of_mem_open
      hx F.property.1.isOpen_compl
    have hg : (⟨U, hu⟩ : countableBasis Cone) ∈ f G := h ▸
      (show (⟨U, hu⟩ : countableBasis Cone) ∈ f F from hU)
    exact hg hxU
  have hi : Injective f := fun F G h ↦ Subtype.ext
    (compl_injective (Subset.antisymm (hsub F G h) (hsub G F h.symm)))
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

private def Thin (S : Set Cone) := ∀ p, {x | x ∈ S ∧ x.p = p}.Countable

private def Hits (S : Set Cone) := ∀ F : Test, (F.val ∩ S).Nonempty

open BernsteinRecursion

private theorem seed : ∃ S, Thin S ∧ Hits S := by
  classical
  have : Nonempty Test := by
    have he : Cone.p '' Set.univ = Set.univ := eq_univ_of_forall fun p ↦
      ⟨point p 1, trivial, by simp [point]⟩
    exact ⟨⟨univ, isClosed_univ, by rw [he, mk_univ, labels_size]⟩⟩
  obtain ⟨j⟩ := (show Nonempty (Test ↪ Index) from tests_size.trans_eq cardinal_index.symm)
  let e := invFun j
  have he : Surjective e := (leftInverse_invFun j.injective).surjective
  let C (a : Index) := Cone.p '' (e a).val
  have hC (a) : #(C a) = 𝔠 := (e a).property.2
  have hw (a) : ∃ x ∈ (e a).val, x.p = (pairs C hC a).1 := (pairs_spec C hC a).1
  choose w hw₁ hw₂ using hw
  refine ⟨range w, fun p ↦ ?_, ?_⟩
  · suffices hs : {x | x ∈ range w ∧ x.p = p}.Subsingleton from hs.countable
    rintro _ ⟨⟨a, rfl⟩, ha⟩ _ ⟨⟨b, rfl⟩, hb⟩
    exact congrArg w (first_injective C hC
      ((hw₂ a).symm.trans ((ha.trans hb.symm).trans (hw₂ b))))
  · intro F
    obtain ⟨a, rfl⟩ := he F
    exact ⟨w a, hw₁ a, mem_range_self a⟩

private theorem shift_fiber (k : ℕ) (p : P) : {q | shift k q = p}.Countable := by
  let f (q : P) (i : Fin k) := q i
  have hi : InjOn f {q | shift k q = p} := by
    intro a ha b hb he
    funext n
    by_cases hn : n < k
    · exact congrFun he ⟨n, hn⟩
    · have hm := congrFun ((show shift k a = p from ha).trans (Eq.symm hb)) n
      simpa [shift, hn] using hm
  exact countable_of_injective_of_countable_image hi (to_countable _)

private theorem thin_image {S : Set Cone} (hs : Thin S) : Thin (move '' S) := by
  intro p
  let Z := ⋃ k : ℕ, ⋃ q ∈ {q | shift k q = p}, {x : Cone | x ∈ S ∧ x.p = q}
  have hz : Z.Countable := countable_iUnion fun k ↦
    (shift_fiber k p).biUnion fun q _ ↦ hs q
  refine (((hz.image move).insert tip).insert (move tip)).mono ?_
  rintro _ ⟨⟨x, hx, rfl⟩, he⟩
  by_cases h : x.t = 0
  · have htip : x = tip := (point_eq x).symm.trans (by rw [h, at_zero])
    exact Or.inl (congrArg move htip)
  by_cases hw : wave x.t = 0
  · exact Or.inr (.inl (by rw [move, hw, at_zero]))
  have hp : shift (band x.t) x.p = p := by simpa [move, point, hw, h] using he
  exact Or.inr (.inr ⟨x, mem_iUnion.mpr ⟨band x.t, mem_iUnion₂.mpr
    ⟨x.p, hp, hx, rfl⟩⟩, rfl⟩)


private theorem selection : ∃ S, Thin S ∧ Hits S ∧ Dense S ∧ tip ∈ S ∧ MapsTo move S S := by
  obtain ⟨C, hc, hh⟩ := seed
  obtain ⟨D, hd, hden⟩ := exists_countable_dense Cone
  let T := C ∪ insert tip D
  have ht : Thin T := by
    intro p
    refine ((hc p).union (hd.insert tip)).mono ?_
    rintro x ⟨h | h, he⟩
    · exact Or.inl ⟨h, he⟩
    · exact Or.inr h
  let E (n : ℕ) := move^[n] '' T
  let S := ⋃ n, E n
  have hsub : T ⊆ S := fun x hx ↦ mem_iUnion.mpr ⟨0, x, hx, rfl⟩
  have he (n : ℕ) : Thin (E n) := by
    induction n with
    | zero => simpa [E] using ht
    | succ n ih =>
      have he' : E (n + 1) = move '' E n := by
        simp only [E, image_image, iterate_succ_apply']
      exact he'.symm ▸ thin_image ih
  refine ⟨S, ?_, ?_, hden.mono (fun _ hx ↦ hsub (.inr (.inr hx))),
    hsub (.inr (.inl rfl)), ?_⟩
  · intro p
    refine (countable_iUnion fun n ↦ he n p).mono ?_
    rintro x ⟨hx, hp⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n, hn, hp⟩
  · intro F
    obtain ⟨x, hx, hxC⟩ := hh F
    exact ⟨x, hx, hsub (.inl hxC)⟩
  · intro x hx
    obtain ⟨n, y, hy, rfl⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n + 1, y, hy, iterate_succ_apply' _ _ _⟩

private theorem meet {S : Set Cone} (hh : Hits S) (ht : tip ∈ S)
    {U V : Set Cone} (hu : IsClosed U) (hv : IsClosed V) (hc : ∀ x, x ∈ U ∪ V)
    (htu : tip ∈ U) (hn : (S ∩ V).Nonempty) : (S ∩ (U ∩ V)).Nonempty := by
  by_contra hd
  have htip : tip ∉ V := fun h ↦ hd ⟨tip, ht, htu, h⟩
  obtain ⟨x, hx, hxv⟩ := hn
  let W := (fun p ↦ point p x.t) ⁻¹' Uᶜ
  have hw : 𝔠 ≤ #W := by
    apply open_labels (hu.isOpen_compl.preimage (point_cont x.t)) (p := x.p)
    change point x.p x.t ∉ U
    rw [point_eq]
    exact fun h ↦ hd ⟨x, hx, h, hxv⟩
  have hsub : W ⊆ Cone.p '' (U ∩ V) := by
    intro p hp
    have hv' : point p x.t ∈ V := (hc _).resolve_left hp
    obtain ⟨_, ⟨r, rfl⟩, h⟩ := isPreconnected_closed_iff.mp (ray p) U V hu hv
      (fun y _ ↦ hc y) ⟨tip, ⟨0, at_zero p⟩, htu⟩ ⟨_, mem_range_self x.t, hv'⟩
    have hr : r ≠ 0 := by
      rintro rfl
      rw [at_zero] at h
      exact htip h.2
    exact ⟨_, h, by simp [point, hr]⟩
  have hcard : #(Cone.p '' (U ∩ V)) = 𝔠 := by
    refine le_antisymm ?_ (hw.trans (mk_le_mk_of_subset hsub))
    exact (mk_subtype_le _).trans_eq labels_size
  exact hd (inter_comm S (U ∩ V) ▸ hh ⟨_, hu.inter hv, hcard⟩)

private theorem connected {S : Set Cone} (hh : Hits S) (hd : Dense S) (ht : tip ∈ S) :
    PreconnectedSpace S := by
  apply isPreconnected_iff_preconnectedSpace.mp
  apply isPreconnected_closed_iff.mpr
  intro U V hu hv hcov hsU hsV
  have hc (x) : x ∈ U ∪ V := closure_minimal hcov (hu.union hv) (hd x)
  rcases hc tip with h | h
  · exact meet hh ht hu hv hc h hsV
  · rw [inter_comm U V]
    exact meet hh ht hv hu (fun x ↦ Or.symm (hc x)) h hsU

private theorem dispersion_at {S : Set Cone} (hs : Thin S) (ht : tip ∈ S) :
    IsTotallyDisconnected ({⟨tip, ht⟩}ᶜ : Set S) := by
    intro C hC hc
    have hp : ContinuousOn Cone.p (Subtype.val '' C) := by
      rintro _ ⟨x, hx, rfl⟩
      have hne : x.val.t ≠ 0 := by
        intro h
        exact hC hx (Subtype.ext ((point_eq x.val).symm.trans (by rw [h, at_zero])))
      apply ContinuousAt.continuousWithinAt
      apply continuousAt_pi.mpr
      intro i
      exact continuousAt_const.congr_of_eventuallyEq (label_stable hne i)
    have hC' := hc.image Subtype.val continuous_subtypeVal.continuousOn
    have him := (hC'.image _ hp).subsingleton
    intro x hx y hy
    have hsub : Subtype.val '' C ⊆ {z : Cone | z ∈ S ∧ z.p = x.val.p} := by
      rintro _ ⟨z, hz, rfl⟩
      exact ⟨z.property, him (mem_image_of_mem _ (mem_image_of_mem _ hz))
        (mem_image_of_mem _ (mem_image_of_mem _ hx))⟩
    exact Subtype.ext ((hs _).isTotallyDisconnected _ hsub hC'
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

private theorem dispersion {S : Set Cone} (hs : Thin S) (ht : tip ∈ S)
    [PreconnectedSpace S] : HasDispersionPoint S where
  exists_point := ⟨⟨tip, ht⟩, dispersion_at hs ht⟩

private theorem witness : ∃ (Y : Type) (_ : TopologicalSpace Y),
    MetrizableSpace Y ∧ SecondCountableTopology Y ∧ Nonempty Y ∧ HasDispersionPoint Y ∧
      ¬FixedPointProperty Y := by
  obtain ⟨S, hs, hh, hd, ht, hm⟩ := selection
  have : PreconnectedSpace S := connected hh hd ht
  refine ⟨S, inferInstance, inferInstance, inferInstance, ⟨⟨tip, ht⟩⟩, dispersion hs ht, ?_⟩
  intro h
  obtain ⟨x, hx⟩ := h.out (fun x ↦ ⟨move x, hm x.property⟩)
    ((move_cont.comp continuous_subtypeVal).subtype_mk _)
  exact move_ne x (congrArg Subtype.val hx)

/-! ## A sequentially discrete refinement -/

private theorem rich {S : Set Cone} (hh : Hits S) (U : Set Cone) (hu : IsOpen U)
    (x : Cone) (hx : x ∈ U) (ht : x.t ≠ 0) : ∃ y ∈ S ∩ U, y.t = x.t := by
  obtain ⟨V, hv, hvx, hsub⟩ := isCompact_singleton.exists_isOpen_closure_subset
    (hu.mem_nhdsSet.mpr (singleton_subset_iff.mpr hx))
  let F := closure V ∩ {z : Cone | z.t = x.t}
  have hc : IsClosed F := isClosed_closure.inter (isClosed_eq cont_t continuous_const)
  have hcard : #(Cone.p '' F) = 𝔠 := by
    have hmem : point x.p x.t ∈ V := by rw [point_eq]; exact hvx rfl
    have hm := open_labels (hv.preimage (point_cont x.t)) (p := x.p) hmem
    refine le_antisymm ((mk_subtype_le _).trans_eq labels_size)
      (hm.trans (mk_le_mk_of_subset ?_))
    intro p hp
    exact ⟨point p x.t, ⟨subset_closure hp, rfl⟩, by simp [point, ht]⟩
  obtain ⟨y, ⟨h₁, h₂⟩, hy⟩ := hh ⟨F, hc, hcard⟩
  exact ⟨y, ⟨hy, hsub h₁⟩, h₂⟩

private theorem plentiful {S : Set Cone} (hh : Hits S) {V : Set S} (hv : IsOpen V)
    (hn : V.Nonempty) (E : Set ℝ) (he : E.Countable) :
    ∃ y ∈ V, y.val.t ∉ E := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
  by_contra h
  let z := point x.val.p (x.val.t + 1)
  have hz : x.val ≠ z := fun e ↦ (lt_add_one x.val.t).ne (congrArg Cone.t e)
  let W := U ∩ {z}ᶜ
  have hw : IsOpen W := hu.inter isClosed_singleton.isOpen_compl
  obtain ⟨f, hf, hfx, hfz⟩ := CompletelyRegularSpace.completely_regular x.val Wᶜ
    hw.isClosed_compl (not_not.mpr (show x.val ∈ W from ⟨hx, hz⟩))
  let g (r : ℝ) := f (point x.val.p r)
  have hsub : f '' range (point x.val.p) ⊆ insert 1 (g '' insert 0 E) := by
    rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
    by_cases hr : point x.val.p r ∈ W
    · refine Or.inr ⟨r, ?_, rfl⟩
      by_cases hr' : r = 0
      · exact Or.inl hr'
      obtain ⟨y, ⟨hy, hyu⟩, heq⟩ := rich hh U hu _ hr.1 hr'
      exact Or.inr (by
        by_contra hne
        exact h ⟨⟨y, hy⟩, hyu, fun hy' ↦ hne ((show y.t = r from heq) ▸ hy')⟩)
    · exact Or.inl (hfz hr)
  have hs := ((((he.insert 0).image g).insert 1).mono hsub).isTotallyDisconnected
    _ Subset.rfl ((ray _).image f hf.continuousOn)
  have h1 : x.val ∈ range (point x.val.p) := ⟨_, point_eq _⟩
  have h2 : z ∈ range (point x.val.p) := mem_range_self _
  exact zero_ne_one (hfx.symm.trans ((hs (mem_image_of_mem f h1) (mem_image_of_mem f h2)).trans
    (hfz (fun he ↦ he.2 rfl))))

private structure Fine (S : Set Cone) where
  val : S

variable {S : Set Cone}

private instance : TopologicalSpace (Fine S) where
  IsOpen A := ∀ x ∈ A, ∃ V : Set S, IsOpen V ∧ x.val ∈ V ∧ ∃ E : Set ℝ, E.Countable ∧
    ∀ y : Fine S, y.val ∈ V → y.val.val.t ∉ E → y ∈ A
  isOpen_univ := fun _ _ ↦ ⟨_, isOpen_univ, trivial, ∅, countable_empty, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    rintro x ⟨h, k⟩
    obtain ⟨A, ha, hx, E, he, hE⟩ := hu x h
    obtain ⟨B, hb, hy, F, hf, hF⟩ := hv x k
    exact ⟨_, ha.inter hb, ⟨hx, hy⟩, _, he.union hf,
      fun y h h' ↦ ⟨hE y h.1 (fun e ↦ h' (.inl e)), hF y h.2 (fun e ↦ h' (.inr e))⟩⟩
  isOpen_sUnion A ha := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨V, hv, hy, E, he, hE⟩ := ha U hu x hx
    exact ⟨_, hv, hy, _, he, fun y h h' ↦ mem_sUnion.mpr ⟨_, hu, hE y h h'⟩⟩

private theorem cont_val : Continuous (Fine.val : Fine S → S) :=
  continuous_def.mpr fun _ ho _ hx ↦ ⟨_, ho, hx, ∅, countable_empty, fun _ h _ ↦ h⟩

private theorem fine_connected [PreconnectedSpace S] (hh : Hits S) :
    PreconnectedSpace (Fine S) where
  isPreconnected_univ := by
    rintro U V hu hv hc ⟨x, _, hx⟩ ⟨y, _, hy⟩
    let L (A : Set (Fine S)) := {z : S | ∃ W : Set S, IsOpen W ∧ z ∈ W ∧
      ∃ E : Set ℝ, E.Countable ∧ ∀ y : Fine S, y.val ∈ W → y.val.val.t ∉ E → y ∈ A}
    have ho (A) : IsOpen (L A) := by
      apply isOpen_iff_mem_nhds.mpr
      rintro z ⟨W, hw, hz, he⟩
      exact mem_of_superset (hw.mem_nhds hz) fun _ h ↦ ⟨_, hw, h, he⟩
    have hcov : (Set.univ : Set S) ⊆ L U ∪ L V := by
      intro z _
      exact (hc (mem_univ ⟨z⟩)).imp (hu _) (hv _)
    obtain ⟨z, _, ⟨A, ha, hza, E, he, hE⟩, B, hb, hzb, F, hf, hF⟩ :=
      isPreconnected_univ _ _ (ho U) (ho V) hcov
        ⟨x.val, trivial, hu _ hx⟩ ⟨y.val, trivial, hv _ hy⟩
    obtain ⟨b, ⟨hba, hbb⟩, hn⟩ := plentiful hh (ha.inter hb) ⟨z, hza, hzb⟩ _ (he.union hf)
    exact ⟨⟨b⟩, trivial, hE _ hba (fun h ↦ hn (.inl h)), hF _ hbb (fun h ↦ hn (.inr h))⟩

private instance : SequentiallyDiscreteSpace (Fine S) where
  eventually_eq_of_tendsto u x h := by
    let A := {y | ∀ n, u n = y → y = x}
    have ho : IsOpen A := by
      intro y hy
      refine ⟨_, isOpen_univ, trivial, _, countable_range (fun n ↦ (u n).val.val.t), ?_⟩
      exact fun z _ hz n he ↦ (hz ⟨n, congrArg (fun a : Fine S ↦ a.val.val.t) he⟩).elim
    filter_upwards [h (ho.mem_nhds (show x ∈ A from fun _ _ ↦ rfl))] with n hn
    exact hn n rfl

private instance : AnticompactSpace (Fine S) where
  finite_of_isCompact K hk := by
    by_contra hinf
    have : Infinite K := infinite_coe_iff.mpr hinf
    let f : ℕ → Fine S := fun n ↦ (Infinite.natEmbedding K n).val
    have hi : Injective f := Subtype.val_injective.comp (Infinite.natEmbedding K).injective
    let U (n : ℕ) := (range f)ᶜ ∪ {f n}
    have ho (n) : IsOpen (U n) := fun _ _ ↦
      ⟨_, isOpen_univ, trivial, _, countable_range (fun k ↦ (f k).val.val.t),
        fun y _ h ↦ Or.inl (by rintro ⟨k, rfl⟩; exact h ⟨k, rfl⟩)⟩
    have hc : K ⊆ ⋃ n, U n := by
      intro x _
      by_cases h : x ∈ range f
      · obtain ⟨n, rfl⟩ := h
        exact mem_iUnion.mpr ⟨n, Or.inr rfl⟩
      exact mem_iUnion.mpr ⟨0, Or.inl h⟩
    obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho hc
    obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset s
    obtain ⟨m, hm, h⟩ :=
      mem_iUnion₂.mp (hs (show f n ∈ K from (Infinite.natEmbedding K n).property))
    exact hn ((hi (h.resolve_left fun h ↦ h (mem_range_self n))) ▸ hm)

private theorem fine_dispersion [HasDispersionPoint S] [PreconnectedSpace (Fine S)] :
    HasDispersionPoint (Fine S) where
  exists_point := by
    obtain ⟨x, hx⟩ := HasDispersionPoint.exists_point (X := S)
    refine ⟨⟨x⟩, ?_⟩
    intro A ha hc
    have hs : Fine.val '' A ⊆ {x}ᶜ := by
      rintro _ ⟨⟨y⟩, hy, rfl⟩ he
      exact ha hy (congrArg Fine.mk he)
    have hi : Injective (Fine.val : Fine S → S) := by
      rintro ⟨a⟩ ⟨b⟩ e
      exact congrArg Fine.mk e
    exact fun _ h _ k ↦ hi (hx _ hs (hc.image Fine.val cont_val.continuousOn)
      (mem_image_of_mem _ h) (mem_image_of_mem _ k))

private theorem fine_not_fixed (hm : MapsTo move S S) : ¬FixedPointProperty (Fine S) := by
  let f (x : S) : S := ⟨move x, hm x.property⟩
  have hf : Continuous f := (move_cont.comp continuous_subtypeVal).subtype_mk _
  let g (x : Fine S) : Fine S := ⟨f x.val⟩
  have hg : Continuous g := by
    refine continuous_def.mpr fun U hu x hx ↦ ?_
    obtain ⟨V, hv, hxv, E, he, hE⟩ := hu (g x) hx
    exact ⟨_, hv.preimage hf, hxv, _, countable_preimage he, fun y hy h ↦ hE _ hy h⟩
  intro h
  obtain ⟨x, hx⟩ := h.out g hg
  exact move_ne x.val (congrArg (fun y : Fine S ↦ y.val.val) hx)

private theorem unbounded (hd : Dense S) : ¬PseudocompactSpace (Fine S) := by
  intro h
  let f : C(Fine S, ℝ) := ⟨fun x ↦ x.val.val.t, cont_t.comp (continuous_subtypeVal.comp cont_val)⟩
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨x, hx, hs⟩ := hd.inter_open_nonempty _ (isOpen_Ioi.preimage cont_t)
    ⟨point 0 (b + 1), lt_add_one b⟩
  exact (show b < x.t from hx).not_ge (hb ⟨⟨⟨x, hs⟩⟩, rfl⟩)

private theorem refined : ∃ (Y : Type) (_ : TopologicalSpace Y), HasDispersionPoint Y ∧
    SequentiallyDiscreteSpace Y ∧ AnticompactSpace Y ∧ ¬FixedPointProperty Y ∧
    ¬PseudocompactSpace Y := by
  obtain ⟨A, hs, hh, hd, ht, hm⟩ := selection
  have : PreconnectedSpace A := connected hh hd ht
  have : HasDispersionPoint A := dispersion hs ht
  have : PreconnectedSpace (Fine A) := fine_connected hh
  exact ⟨Fine A, inferInstance, fine_dispersion, inferInstance, inferInstance,
    fine_not_fixed hm, unbounded hd⟩


/-! ## Countably many copies sharing the tip -/

private abbrev Spread (A : Set Cone) :=
  ↥({x : A × ℝ | ∃ q : ℚ, x.2 = (q : ℝ) * x.1.val.t} : Set (A × ℝ))

private def copyAt (q : ℚ) (x : S) : Spread S :=
  ⟨(x, (q : ℝ) * x.val.t), q, rfl⟩

private theorem spread_connected [PreconnectedSpace S] (ht : tip ∈ S) :
    PreconnectedSpace (Spread S) := by
  have hcover : (Set.univ : Set (Spread S)) = ⋃ q : ℚ, range (copyAt q) := by
    refine (eq_univ_of_forall ?_).symm
    rintro ⟨⟨x, y⟩, q, hq⟩
    exact mem_iUnion.mpr ⟨q, x, Subtype.ext (Prod.ext rfl hq.symm)⟩
  rw [preconnectedSpace_iff_univ, hcover]
  refine isPreconnected_iUnion ⟨copyAt 0 ⟨tip, ht⟩, mem_iInter.mpr fun q ↦ ?_⟩ ?_
  · exact ⟨⟨tip, ht⟩, by simp [copyAt, tip, point]⟩
  · intro q
    exact isPreconnected_range ((continuous_id.prodMk
      (continuous_const.mul (cont_t.comp continuous_subtypeVal))).subtype_mk _)

private theorem spread_dispersion [PreconnectedSpace (Spread S)]
    (ht : tip ∈ S) (hs : Thin S) : HasDispersionPoint (Spread S) where
  exists_point := by
    let x : S := ⟨tip, ht⟩
    let π (z : Spread S) := z.val.1
    have hc : Continuous π := continuous_subtypeVal.fst
    have ht' : IsTotallyDisconnected ({x}ᶜ : Set S) :=
      dispersion_at hs ht
    refine ⟨copyAt 0 x, ?_⟩
    intro C hC hconn
    have hsub : π '' C ⊆ {x}ᶜ := by
      rintro _ ⟨⟨⟨a, r⟩, q, hq⟩, ha, rfl⟩ he
      change a = x at he
      subst a
      apply hC ha
      exact Subtype.ext (Prod.ext rfl (by simpa [x, tip, point, copyAt] using hq))
    have hπ := ht' _ hsub (hconn.image π hc.continuousOn)
    intro z hz w hw
    have he : z.val.1 = w.val.1 := hπ (mem_image_of_mem _ hz) (mem_image_of_mem _ hw)
    let f (z : Spread S) := z.val.2
    let g (q : ℚ) := (q : ℝ) * w.val.1.val.t
    have hs' : f '' C ⊆ range g := by
      rintro _ ⟨a, ha, rfl⟩
      have h : a.val.1 = w.val.1 := hπ (mem_image_of_mem _ ha) (mem_image_of_mem _ hw)
      obtain ⟨q, hq⟩ := a.property
      exact ⟨q, by simp only [f, g, hq, h]⟩
    have hf : Continuous f := continuous_subtypeVal.snd
    have hg := (countable_range g).isTotallyDisconnected _ hs' (hconn.image f hf.continuousOn)
    exact Subtype.ext (Prod.ext he (hg (mem_image_of_mem _ hz) (mem_image_of_mem _ hw)))

private theorem spread_unbounded (hd : Dense S) : ¬PseudocompactSpace (Spread S) := by
  intro h
  let f : C(Spread S, ℝ) := ⟨fun x ↦ x.val.1.val.t,
    cont_t.comp (continuous_subtypeVal.comp continuous_subtypeVal.fst)⟩
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨x, hx, hs⟩ := hd.inter_open_nonempty _ (isOpen_Ioi.preimage cont_t)
    ⟨point 0 (b + 1), lt_add_one b⟩
  exact (show b < x.t from hx).not_ge (hb ⟨copyAt 0 ⟨x, hs⟩, rfl⟩)

private theorem spread_meagre [PreconnectedSpace (Spread S)] (hd : Dense S) :
    IsMeagre (Set.univ : Set (Spread S)) := by
  obtain ⟨x, hx, hxs⟩ := hd.inter_open_nonempty _ (isOpen_Ioi.preimage cont_t)
    ⟨point 0 1, (zero_lt_one : (0 : ℝ) < 1)⟩
  have hpos : ∀ V : Set (Spread S), IsOpen V → V.Nonempty →
      ∃ z ∈ V, z.val.1.val.t ≠ 0 := by
    intro V hv hn
    by_contra! h
    have hs : V.Subsingleton := by
      intro a ha b hb
      have htip (z : Spread S) (hz : z ∈ V) : z.val.1.val = tip :=
        (point_eq z.val.1.val).symm.trans (by rw [h z hz, at_zero])
      obtain ⟨q, hq⟩ := a.property
      obtain ⟨r, hr⟩ := b.property
      exact Subtype.ext (Prod.ext (Subtype.ext ((htip _ ha).trans (htip _ hb).symm))
        (by rw [hq, hr, h _ ha, h _ hb, mul_zero, mul_zero]))
    have he : V = Set.univ := (isClopen_iff.mp ⟨hs.finite.isClosed, hv⟩).resolve_left
      hn.ne_empty
    exact (show 0 < x.t from hx).ne' (h (copyAt 0 ⟨x, hxs⟩) (by rw [he]; trivial))
  let U (q : ℚ) := {z : Spread S | z.val.2 ≠ (q : ℝ) * z.val.1.val.t}
  have hu (q) : IsOpen (U q) := isOpen_ne_fun continuous_subtypeVal.snd
    (continuous_const.mul (cont_t.comp (continuous_subtypeVal.comp continuous_subtypeVal.fst)))
  have hu' (q) : Dense (U q) := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨z, hz, hne⟩ := hpos V hv hn
    let f (a : ℚ) : Spread S := copyAt a z.val.1
    have hf : Continuous f := by
      refine Continuous.subtype_mk ?_ _
      exact continuous_const.prodMk (Rat.continuous_coe_real.mul continuous_const)
    obtain ⟨a, ha⟩ := z.property
    have he : f a = z := Subtype.ext (Prod.ext rfl ha.symm)
    obtain ⟨b, hb, hn⟩ := (dense_compl_singleton q).inter_open_nonempty _
      (hv.preimage hf) ⟨a, show f a ∈ V by rw [he]; exact hz⟩
    exact ⟨_, hb, fun he ↦ hn (Rat.cast_injective (mul_right_cancel₀ hne he))⟩
  have hm (q) : IsNowhereDense (U q)ᶜ := by
    rw [IsNowhereDense, (hu q).isClosed_compl.closure_eq, interior_eq_empty_iff_dense_compl,
      compl_compl]
    exact hu' q
  refine (isMeagre_iUnion fun q ↦ (hm q).isMeagre).mono ?_
  intro z _
  obtain ⟨q, hq⟩ := z.property
  exact mem_iUnion.mpr ⟨q, fun h ↦ h hq⟩

private theorem spread : ∃ (Y : Type) (_ : TopologicalSpace Y),
    MetrizableSpace Y ∧ SecondCountableTopology Y ∧ HasDispersionPoint Y ∧
      ¬BaireSpace Y ∧ ¬PseudocompactSpace Y ∧ IsMeagre (Set.univ : Set Y) := by
  obtain ⟨A, hs, hh, hd, ht, _⟩ := selection
  have : PreconnectedSpace A := connected hh hd ht
  have : PreconnectedSpace (Spread A) := spread_connected ht
  have hm := spread_meagre hd
  exact ⟨Spread A, inferInstance, inferInstance, inferInstance, spread_dispersion ht hs,
    fun _ ↦ not_isMeagre_of_isOpen isOpen_univ ⟨copyAt 0 ⟨tip, ht⟩, trivial⟩ hm,
    spread_unbounded hd, hm⟩


private theorem not_weak {Y : Type} [TopologicalSpace Y] [Nonempty Y] [T2Space Y]
    [HasDispersionPoint Y] (h : ¬FixedPointProperty Y) : ¬WeaklyLocallyCompactSpace Y := by
  intro hw
  have : Subsingleton Y := subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace
  exact h ⟨fun _ _ ↦ ⟨Classical.arbitrary Y, Subsingleton.elim _ _⟩⟩

end

public section

/-- TBE-OP-6746. A dispersion point and a KC square without the fixed point property. -/
theorem op6746 : Curated100Frontier6746 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, kcSquare_of_t2Space, hf⟩

/-- TBE-OP-6747. A KC dispersion point space without the fixed point property. -/
theorem op6747 : Curated100Frontier6747 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, kcSpace_of_t2Space, hf⟩

/-- TBE-OP-6748. A dispersion point, unique sequential limits and no fixed point property. -/
theorem op6748 : Curated100Frontier6748 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  have : KCSpace Y := kcSpace_of_t2Space
  exact ⟨Y, inferInstance, hd, uniqueSequentialLimitsSpace_of_kcSpace, hf⟩

/-- TBE-OP-6804. Functionally Hausdorff dispersion space without the fixed point property. -/
theorem op6804 : Curated100Frontier6804 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, inferInstance, hd, hf⟩

/-- TBE-OP-6806. A Urysohn dispersion point space without the fixed point property. -/
theorem op6806 : Curated100Frontier6806 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, inferInstance, hf⟩

/-- TBE-OP-6807. A Hausdorff dispersion point space without the fixed point property. -/
theorem op6807 : Curated100Frontier6807 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, inferInstance, hf⟩

/-- TBE-OP-6932. A metrizable dispersion point space without the fixed point property. -/
theorem op6932 : Curated100Frontier6932 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, inferInstance, hf⟩

/-- TBE-OP-6934. Fully normal dispersion point space without the fixed point property. -/
theorem op6934 : Curated100Frontier6934 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩, hd, hf⟩

/-- TBE-OP-6935. Submetrizable dispersion point space without the fixed point property. -/
theorem op6935 : Curated100Frontier6935 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, inferInstance, hf⟩

/-- TBE-OP-7101. Realcompact dispersion point space without the fixed point property. -/
theorem op7101 : Curated100Frontier7101 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, realcompactSpace_of_lindelofSpace, hf⟩

/-- TBE-OP-7421. Dispersion point, neither the fixed point property nor weak local compactness. -/
theorem op7421 : Curated100Frontier7421 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  exact ⟨Y, inferInstance, hd, hf, not_weak hf⟩

/-- TBE-OP-7741. Dispersion point, no fixed point property and no local relative compactness. -/
theorem op7741 : Curated100Frontier7741 := by
  obtain ⟨Y, _, _, _, _, hd, hf⟩ := witness
  refine ⟨Y, inferInstance, hd, hf, fun h ↦ not_weak hf ⟨fun y ↦ ?_⟩⟩
  obtain ⟨K, hk, _, hc⟩ := locallyRelativelyCompactSpace_iff_closed.mp h y
  exact ⟨K, hc, hk⟩

/-- TBE-OP-7012. Sequentially discrete dispersion point space without the fixed point property. -/
theorem op7012 : Curated100Frontier7012 := by
  obtain ⟨Y, _, h, hs, _, hf, _⟩ := refined
  exact ⟨Y, inferInstance, h, hs, hf⟩

/-- TBE-OP-7155. Sequentially discrete dispersion point space which is not strongly connected. -/
theorem op7155 : Curated100Frontier7155 := by
  obtain ⟨Y, _, h, hs, _, _, hp⟩ := refined
  refine ⟨Y, inferInstance, h, hs, fun hc ↦ hp ⟨fun f ↦ ?_⟩⟩
  obtain ⟨x, _⟩ := h.exists_point
  exact ⟨⟨f x, by rintro _ ⟨y, rfl⟩; exact (hc.apply_eq_apply f y x).le⟩,
    ⟨f x, by rintro _ ⟨y, rfl⟩; exact (hc.apply_eq_apply f x y).le⟩⟩

/-- TBE-OP-7250. Sequentially discrete dispersion point space which is not pseudocompact. -/
theorem op7250 : Curated100Frontier7250 := by
  obtain ⟨Y, _, h, hs, _, _, hp⟩ := refined
  exact ⟨Y, inferInstance, h, hs, hp⟩

/-- TBE-OP-8223. Anticompact dispersion point space which is not pseudocompact. -/
theorem op8223 : Curated100Frontier8223 := by
  obtain ⟨Y, _, h, _, ha, _, hp⟩ := refined
  exact ⟨Y, inferInstance, ha, h, hp⟩

/-- TBE-OP-9333. Dispersion point, no nontrivial convergent sequence, not pseudocompact. -/
theorem op9333 : Curated100Frontier9333 := by
  obtain ⟨Y, _, h, hs, _, _, hp⟩ := refined
  refine ⟨Y, inferInstance, h, fun hn ↦ ?_, hp⟩
  obtain ⟨f, x, hi, ht⟩ := hn.out
  obtain ⟨n, h⟩ := eventually_atTop.1 (hs.eventually_eq_of_tendsto f x ht)
  exact (Nat.ne_of_lt (Nat.lt_succ_self n))
    (hi ((h n le_rfl).trans (h _ (Nat.le_succ n)).symm))

/-- TBE-OP-8691. A meagre dispersion point space which is not pseudocompact. -/
theorem op8691 : Curated100Frontier8691 := by
  obtain ⟨Y, _, _, _, h, _, hp, hm⟩ := spread
  exact ⟨Y, inferInstance, h, hp, fun hn ↦ hn hm⟩

/-- TBE-OP-8711. Dispersion point, neither Baire nor strongly connected. -/
theorem op8711 : Curated100Frontier8711 := by
  obtain ⟨Y, _, _, _, h, hb, hp, _⟩ := spread
  exact ⟨Y, inferInstance, h, hb, fun _ ↦ hp inferInstance⟩

/-- TBE-OP-8754. Functionally Hausdorff dispersion point space which is not Baire. -/
theorem op8754 : Curated100Frontier8754 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, inferInstance, h, hb⟩

/-- TBE-OP-9075. Completely regular dispersion point space which is not Baire. -/
theorem op9075 : Curated100Frontier9075 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, inferInstance, h, hb⟩

/-- TBE-OP-9077. Metrizable dispersion point space which is not Baire. -/
theorem op9077 : Curated100Frontier9077 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, h, inferInstance, hb⟩

/-- TBE-OP-9078. Dispersion point, neither Baire nor pseudocompact. -/
theorem op9078 : Curated100Frontier9078 := by
  obtain ⟨Y, _, _, _, h, hb, hp, _⟩ := spread
  exact ⟨Y, inferInstance, h, hb, hp⟩

/-- TBE-OP-9705. Fully normal dispersion point space which is not Baire. -/
theorem op9705 : Curated100Frontier9705 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩, h, hb⟩

/-- TBE-OP-9706. Perfectly normal dispersion point space which is not Baire. -/
theorem op9706 : Curated100Frontier9706 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, h, inferInstance, hb⟩

/-- TBE-OP-9873. Realcompact dispersion point space which is not Baire. -/
theorem op9873 : Curated100Frontier9873 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, h, realcompactSpace_of_lindelofSpace, hb⟩

/-- TBE-OP-10119. Submetrizable dispersion point space which is not Baire. -/
theorem op10119 : Curated100Frontier10119 := by
  obtain ⟨Y, _, _, _, h, hb, _⟩ := spread
  exact ⟨Y, inferInstance, h, inferInstance, hb⟩


end

end TopologyByExample.OpenProblems.Solutions.Dijkstra

end _Consolidated_014

-- Source: DimHereditary.lean
section _Consolidated_015

/-!
# Heredity from Gδ subspaces

A countable family of disjoint closed pairs in a subspace extends to a countable family of
disjoint closed pairs in a larger Gδ subspace. To obtain the larger subspace, remove the
intersections of the ambient closures of the two members of each pair.

This proves the Gδ-heredity criteria for weak infinite-dimensionality and for w-m-C spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.CoverTests

open Opit2Ch57To70

variable {X : Type} [TopologicalSpace X]

private def extendClosed {S G : Set X} (F : Set S) : Set G :=
  (Subtype.val : G → X) ⁻¹' closure ((Subtype.val : S → X) '' F)

private theorem isClosed_extendClosed {S G : Set X} (F : Set S) :
    IsClosed (extendClosed (G := G) F) :=
  isClosed_closure.preimage continuous_subtypeVal

private theorem preimage_extendClosed {S G : Set X} (hSG : S ⊆ G) {F : Set S}
    (hF : IsClosed F) : (inclusion hSG) ⁻¹' extendClosed F = F :=
  (IsEmbedding.subtypeVal.closure_eq_preimage_closure_image F).symm.trans hF.closure_eq

private theorem exists_gdelta_separating_pairs {S : Set X} {ι : Type} [Countable ι]
    (A B : ι → Set S)
    (hAB : ∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) :
    ∃ G : Set X, IsGδ G ∧ S ⊆ G ∧ ∀ i, Disjoint (extendClosed (G := G) (A i))
      (extendClosed (G := G) (B i)) := by
  let C (F : Set S) : Set X := closure (Subtype.val '' F)
  let G := ⋂ i, (C (A i) ∩ C (B i))ᶜ
  refine ⟨G, IsGδ.iInter_of_isOpen (fun _ ↦ (isClosed_closure.inter isClosed_closure).isOpen_compl),
    ?_, ?_⟩
  · intro x hx
    refine mem_iInter.mpr fun i hmem ↦ ?_
    obtain ⟨ha, hb, hd⟩ := hAB i
    have hxA : (⟨x, hx⟩ : S) ∈ A i :=
      ha.closure_eq ▸ (IsEmbedding.subtypeVal.closure_eq_preimage_closure_image (A i)).symm ▸ hmem.1
    have hxB : (⟨x, hx⟩ : S) ∈ B i :=
      hb.closure_eq ▸ (IsEmbedding.subtypeVal.closure_eq_preimage_closure_image (B i)).symm ▸ hmem.2
    exact Set.disjoint_left.mp hd hxA hxB
  · intro i
    exact Set.disjoint_left.mpr fun x hxA hxB ↦ (mem_iInter.mp x.property i) ⟨hxA, hxB⟩

/-- TBE-OP-4489. Weak infinite-dimensionality of every Gδ subspace implies the same property
for every subspace. -/
theorem tbe_op_4489 : QagtPartQ1.FedorchukGDeltaWidImpliesHereditarilyWid := by
  intro X _ _ _ H S A B hAB
  obtain ⟨G, hG, hSG, hd⟩ := exists_gdelta_separating_pairs A B hAB
  let e := inclusion hSG
  obtain ⟨U, V, hUV, hcov⟩ := H G hG (fun n ↦ extendClosed (A n)) (fun n ↦ extendClosed (B n))
    (fun n ↦ ⟨isClosed_extendClosed (A n), isClosed_extendClosed (B n), hd n⟩)
  refine ⟨fun n ↦ e ⁻¹' U n, fun n ↦ e ⁻¹' V n, ?_, ?_⟩
  · intro n
    obtain ⟨hu, hv, huv, ha, hb⟩ := hUV n
    refine ⟨hu.preimage (continuous_inclusion hSG), hv.preimage (continuous_inclusion hSG),
      huv.preimage e, ?_, ?_⟩
    · simpa only [e, preimage_extendClosed hSG (hAB n).1] using preimage_mono (f := e) ha
    · simpa only [e, preimage_extendClosed hSG (hAB n).2.1] using preimage_mono (f := e) hb
  · apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    apply eq_empty_iff_forall_notMem.mp hcov (e x)
    exact mem_iInter.mpr fun n ↦ mem_iInter.mp hx n

/-- TBE-OP-4678. In a hereditarily normal T₁ space, the w-m-C property is hereditary
if it holds for each Gδ subspace. -/
theorem tbe_op_4678 : FedorchukGDeltaHereditaryWeakMC := by
  classical
  intro m _ X _ hcn ht H S
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro Φ hΦ hess
  have (n : ℕ) : Finite (Φ n) := (hΦ n).2.2.1.to_subtype
  let I := Σ n : ℕ, {p : Φ n × Φ n // p.1 ≠ p.2}
  let A (i : I) : Set S := i.2.val.1.val
  let B (i : I) : Set S := i.2.val.2.val
  have hAB (i : I) : IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i) := by
    refine ⟨(hΦ i.1).1 _ i.2.val.1.property, (hΦ i.1).1 _ i.2.val.2.property, ?_⟩
    exact (hΦ i.1).2.1 i.2.val.1.property i.2.val.2.property
      (fun he ↦ i.2.property (Subtype.ext he))
  obtain ⟨G, hG, hSG, hd⟩ := exists_gdelta_separating_pairs A B hAB
  let e := inclusion hSG
  let c : Set S → Set G := extendClosed
  let Ψ (n : ℕ) : Set (Set G) := c '' Φ n
  have hΨ (n : ℕ) : (∀ F ∈ Ψ n, IsClosed F) ∧ (Ψ n).PairwiseDisjoint id ∧
      (Ψ n).Finite ∧ (Ψ n).ncard ≤ m := by
    refine ⟨?_, ?_, (hΦ n).2.2.1.image c, (ncard_image_le (hΦ n).2.2.1).trans (hΦ n).2.2.2⟩
    · rintro _ ⟨F, _, rfl⟩
      exact isClosed_extendClosed F
    · rintro _ ⟨F, hF, rfl⟩ _ ⟨K, hK, rfl⟩ hne
      exact hd ⟨n, ⟨(⟨F, hF⟩, ⟨K, hK⟩), fun he ↦ hne (congrArg (c ∘ Subtype.val) he)⟩⟩
  have hΨne : ∃ n, (Ψ n).Nonempty := by
    obtain ⟨n, hn⟩ := hess.1
    exact ⟨n, hn.image c⟩
  have hex : ∃ O : ℕ → Set G → Set G,
      (∀ n, (∀ F ∈ Ψ n, IsOpen (O n F) ∧ F ⊆ O n F) ∧ (Ψ n).PairwiseDisjoint (O n)) ∧
      ⋃ n, ⋃ F ∈ Ψ n, O n F = univ := by
    by_contra hno
    exact (H G hG).2.2 Ψ hΨ ⟨hΨne, hno⟩
  obtain ⟨O, hO, hcov⟩ := hex
  apply hess.2
  refine ⟨fun n F ↦ e ⁻¹' O n (c F), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · intro F hF
    have ho := (hO n).1 _ (mem_image_of_mem c hF)
    refine ⟨ho.1.preimage (continuous_inclusion hSG), ?_⟩
    simpa only [e, c, preimage_extendClosed hSG ((hΦ n).1 F hF)] using
      preimage_mono (f := e) ho.2
  · intro F hF K hK hne
    have hne' : c F ≠ c K := by
      intro he
      apply hne
      rw [← preimage_extendClosed hSG ((hΦ n).1 F hF),
        ← preimage_extendClosed hSG ((hΦ n).1 K hK)]
      exact congrArg (fun W ↦ e ⁻¹' W) he
    exact ((hO n).2 (mem_image_of_mem c hF) (mem_image_of_mem c hK) hne').preimage e
  · apply eq_univ_of_forall
    intro x
    have hx : e x ∈ ⋃ n, ⋃ F ∈ Ψ n, O n F := hcov ▸ mem_univ _
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨_, ⟨F, hF, rfl⟩, hxF⟩ := mem_iUnion₂.mp hn
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨F, hF, hxF⟩⟩

/-- A disjoint expansion for a sequence with prescribed row sizes. Indices are
retained even when several closed sets in one row are empty. -/
def ExpandsIndexed (k : ℕ → ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ F : ∀ n, Fin (k n) → Set X, (∀ n i, IsClosed (F n i)) →
    (∀ n, Pairwise fun i j ↦ Disjoint (F n i) (F n j)) →
    ∃ O : ∀ n, Fin (k n) → Set X, (∀ n i, IsOpen (O n i) ∧ F n i ⊆ O n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (O n i) (O n j)) ∧
      ∀ x, ∃ n i, x ∈ O n i

/-- The same heredity statement holds for the indexed closed systems in Fedorchuk's
Definition 1.12. It works for each sequence of row sizes separately. -/
theorem expandsIndexed_of_gdelta (k : ℕ → ℕ)
    (h : ∀ G : Set X, IsGδ G → ExpandsIndexed k G) (S : Set X) : ExpandsIndexed k S := by
  intro F hf hd
  let I := Σ n : ℕ, {p : Fin (k n) × Fin (k n) // p.1 ≠ p.2}
  let A (i : I) := F i.1 i.2.val.1
  let B (i : I) := F i.1 i.2.val.2
  obtain ⟨G, hg, hsg, hd'⟩ := exists_gdelta_separating_pairs A B fun i ↦
    ⟨hf _ _, hf _ _, hd _ i.2.property⟩
  obtain ⟨O, ho, hdis, hc⟩ := h G hg (fun n i ↦ extendClosed (F n i))
    (fun _ _ ↦ isClosed_extendClosed _)
    (fun n i j hij ↦ hd' ⟨n, ⟨(i, j), hij⟩⟩)
  refine ⟨fun n i ↦ inclusion hsg ⁻¹' O n i, ?_,
    fun n _ _ hij ↦ (hdis n hij).preimage _, fun x ↦ hc (inclusion hsg x)⟩
  intro n i
  refine ⟨(ho n i).1.preimage (continuous_inclusion hsg), ?_⟩
  simpa only [preimage_extendClosed hsg (hf n i)] using
    preimage_mono (f := inclusion hsg) (ho n i).2

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_015

-- Source: EvenTails.lean
section _Consolidated_016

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

end _Consolidated_016

-- Source: ExploitAudit/CuratedCompactUniformUltrafilter.lean
section _Consolidated_017

/-!
# Curated frontier rows witnessed by Compactified uniform ultrafilter topology on ω₁ × ℕ

Each row below asks for a space with three listed properties; the space
`TopologyByExample.CompactUniformUltrafilterOmegaOne` has them, by its recorded properties and the
library's implication theorems.

Found by the leaderboard-exploit audit: the row was already witnessed by a space of the library.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter

open TopologyByExample.OpenProblems.FrontierMined

theorem derive10007Rule0 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X]
    [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_hyperconnected_t1_sober
theorem derive10007Rule1 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive10007Rule2 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
    inferInstance
theorem derive10007Rule3 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology
theorem derive10007Rule4 (X : Type u) [TopologicalSpace X]
    [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace
theorem derive10007 (X : Type) [t : TopologicalSpace X] (h0 : ¬(BaireSpace X)) (h1 :
    TopologyByExample.BiconnectedSpace X) (h2 : LocallyConnectedSpace X) (h3 :
    ¬(TopologicalSpace.SeparableSpace X)) (h4 : T1Space X) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (¬(TopologicalSpace.SeparableSpace X)) ∧
    (¬(TopologyByExample.SoberSpace X)) := by
  have h5 : PreirreducibleSpace X := (@derive10007Rule1 X t h4 h2 h1)
  have h6 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := (fun hx ↦ h0 (@derive10007Rule4 X
      t hx))
  have h7 : ¬(DiscreteTopology X) := (fun hx ↦ h6 (@derive10007Rule3 X t hx))
  have h8 : ¬(Subsingleton X) := (fun hx ↦ h7 (@derive10007Rule2 X t hx))
  have h9 : ¬(TopologyByExample.SoberSpace X) := (fun hx ↦ h8 (@derive10007Rule0 X t h5 h4 hx))
  exact ⟨h1, h3, h9⟩

/-- TBE-OP-10007: witnessed by Compactified uniform ultrafilter topology on ω₁ × ℕ (content space
`compact-uniform-ultrafilter-omega1`). -/
theorem op10007 : Curated100Frontier10007 :=
  ⟨TopologyByExample.CompactUniformUltrafilterOmegaOne, inferInstance,
    derive10007 TopologyByExample.CompactUniformUltrafilterOmegaOne
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_baireSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.biconnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.locallyConnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_separableSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.t1Space⟩

theorem derive10200Rule0 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologicalSpace.SeparableSpace
    X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.not_separable_countableDenseHomogeneous h1
theorem derive10200Rule1 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X]
    [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_hyperconnected_t1_sober
theorem derive10200Rule2 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive10200Rule3 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
    inferInstance
theorem derive10200Rule4 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology
theorem derive10200Rule5 (X : Type u) [TopologicalSpace X]
    [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace
theorem derive10200 (X : Type) [t : TopologicalSpace X] (h0 : ¬(BaireSpace X)) (h1 :
    TopologyByExample.BiconnectedSpace X) (h2 : LocallyConnectedSpace X) (h3 :
    ¬(TopologicalSpace.SeparableSpace X)) (h4 : T1Space X) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (¬(TopologyByExample.SoberSpace X)) := by
  have h5 : TopologyByExample.CountableDenseHomogeneousSpace X := (@derive10200Rule0 X t h3)
  have h6 : PreirreducibleSpace X := (@derive10200Rule2 X t h4 h2 h1)
  have h7 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := (fun hx ↦ h0 (@derive10200Rule5 X
      t hx))
  have h8 : ¬(DiscreteTopology X) := (fun hx ↦ h7 (@derive10200Rule4 X t hx))
  have h9 : ¬(Subsingleton X) := (fun hx ↦ h8 (@derive10200Rule3 X t hx))
  have h10 : ¬(TopologyByExample.SoberSpace X) := (fun hx ↦ h9 (@derive10200Rule1 X t h6 h4 hx))
  exact ⟨h1, h5, h10⟩

/-- TBE-OP-10200: witnessed by Compactified uniform ultrafilter topology on ω₁ × ℕ (content space
`compact-uniform-ultrafilter-omega1`). -/
theorem op10200 : Curated100Frontier10200 :=
  ⟨TopologyByExample.CompactUniformUltrafilterOmegaOne, inferInstance,
    derive10200 TopologyByExample.CompactUniformUltrafilterOmegaOne
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_baireSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.biconnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.locallyConnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_separableSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.t1Space⟩


theorem derive10414 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : ¬(TopologyByExample.HasCountableDispersionSet X)) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (¬(TopologyByExample.HasCountableDispersionSet X)) := by
  exact ⟨h0, h1⟩

/-- TBE-OP-10414: witnessed by Compactified uniform ultrafilter topology on ω₁ × ℕ (content space
`compact-uniform-ultrafilter-omega1`). -/
theorem op10414 : Curated100Frontier10414 :=
  ⟨TopologyByExample.CompactUniformUltrafilterOmegaOne, inferInstance,
    derive10414 TopologyByExample.CompactUniformUltrafilterOmegaOne
        TopologyByExample.CompactUniformUltrafilterOmegaOne.biconnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_hasCountableDispersionSet⟩

theorem derive9183Rule0 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_preirreducibleSpace
theorem derive9183Rule1 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive9183 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : LocallyConnectedSpace X) (h2 : ¬(TopologicalSpace.SeparableSpace X)) (h3 : T1Space X) :
    (TopologyByExample.BiconnectedSpace X) ∧
    (ExtremallyDisconnected X) ∧
    (¬(TopologicalSpace.SeparableSpace X)) := by
  have h4 : PreirreducibleSpace X := (@derive9183Rule1 X t h3 h1 h0)
  have h5 : ExtremallyDisconnected X := (@derive9183Rule0 X t h4)
  exact ⟨h0, h5, h2⟩

/-- TBE-OP-9183: witnessed by Compactified uniform ultrafilter topology on ω₁ × ℕ (content space
`compact-uniform-ultrafilter-omega1`). -/
theorem op9183 : Curated100Frontier9183 :=
  ⟨TopologyByExample.CompactUniformUltrafilterOmegaOne, inferInstance,
    derive9183 TopologyByExample.CompactUniformUltrafilterOmegaOne
        TopologyByExample.CompactUniformUltrafilterOmegaOne.biconnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.locallyConnectedSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.not_separableSpace
        TopologyByExample.CompactUniformUltrafilterOmegaOne.t1Space⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUniformUltrafilter

end
end _Consolidated_017

-- Source: ExploitAudit/CuratedHomogeneousCellularity.lean
section _Consolidated_018

/-!
# Curated frontier rows witnessed by Homogeneous compactum of cellularity ℵ₁

Each row below asks for a space with three listed properties; the space
`TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne` has them, by its recorded
properties and the library's implication theorems.

Found by the leaderboard-exploit audit: the row was already witnessed by a space of the library.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity

open TopologyByExample.OpenProblems.FrontierMined

theorem derive8821Rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
theorem derive8821 (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h2 :
    TopologyByExample.HomogeneousSpace X) :
    (CountablyCompactSpace X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : CountablyCompactSpace X := (@derive8821Rule0 X t h0)
  exact ⟨h3, h2, h1⟩

/-- TBE-OP-8821: witnessed by Homogeneous compactum of cellularity ℵ₁ (content space
`homogeneous-cellularity-aleph-one`). -/
theorem op8821 : Curated100Frontier8821 :=
  ⟨TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne, inferInstance,
    derive8821 TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
        inferInstance
        TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
        inferInstance⟩

theorem derive8822Rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
theorem derive8822 (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h2 :
    TopologyByExample.HomogeneousSpace X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (SigmaCompactSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : SigmaCompactSpace X := (@derive8822Rule0 X t h0)
  exact ⟨h2, h3, h1⟩

/-- TBE-OP-8822: witnessed by Homogeneous compactum of cellularity ℵ₁ (content space
`homogeneous-cellularity-aleph-one`). -/
theorem op8822 : Curated100Frontier8822 :=
  ⟨TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne, inferInstance,
    derive8822 TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
        inferInstance
        TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
        inferInstance⟩


theorem derive8908 (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h2 :
    TopologyByExample.HomogeneousSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  exact ⟨h0, h2, h1⟩

/-- TBE-OP-8908: witnessed by Homogeneous compactum of cellularity ℵ₁ (content space
`homogeneous-cellularity-aleph-one`). -/
theorem op8908 : Curated100Frontier8908 :=
  ⟨TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne, inferInstance,
    derive8908 TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
        inferInstance
        TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
        inferInstance⟩

theorem derive8985Rule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance
theorem derive8985Rule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
theorem derive8985 (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h2 :
    TopologyByExample.HomogeneousSpace X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (TopologyByExample.PseudocompactSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : CountablyCompactSpace X := (@derive8985Rule1 X t h0)
  have h4 : TopologyByExample.PseudocompactSpace X := (@derive8985Rule0 X t h3)
  exact ⟨h2, h4, h1⟩

/-- TBE-OP-8985: witnessed by Homogeneous compactum of cellularity ℵ₁ (content space
`homogeneous-cellularity-aleph-one`). -/
theorem op8985 : Curated100Frontier8985 :=
  ⟨TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne, inferInstance,
    derive8985 TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
        inferInstance
        TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
        inferInstance⟩

theorem derive9082Rule0 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X]
    [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace
theorem derive9082Rule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
theorem derive9082Rule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
theorem derive9082 (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h2 :
    TopologyByExample.HomogeneousSpace X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : SigmaCompactSpace X := (@derive9082Rule1 X t h0)
  have h4 : WeaklyLocallyCompactSpace X := (@derive9082Rule2 X t h0)
  have h5 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := (@derive9082Rule0 X t h3 h4)
  exact ⟨h2, h5, h1⟩

/-- TBE-OP-9082: witnessed by Homogeneous compactum of cellularity ℵ₁ (content space
`homogeneous-cellularity-aleph-one`). -/
theorem op9082 : Curated100Frontier9082 :=
  ⟨TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne, inferInstance,
    derive9082 TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
        inferInstance
        TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
        inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity

end
end _Consolidated_018

-- Source: ExploitAudit/Equivalences.lean
section _Consolidated_019

/-!
# Duplicate catalogue statements

Each theorem below shows that two catalogue statements, recorded from different sources, are
equivalent. Most are the same proposition up to the order of conjuncts; the widely connected
pair differs in how complete metrizability is expressed (a complete metric, or a topology
admitting one).

Found by the leaderboard-exploit audit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.Equivalences

open TopologyByExample.OpenProblems

/-- TBE-OP-1234 is TBE-OP-0927: both ask whether the homeomorphism group of the pseudo-arc is
infinite-dimensional. -/
theorem brechner1_iff_rogers :
    PearlTopologyProceedings2.Brechner1PseudoArcHomeoGroupInfiniteDimensional ↔
      Opit1GeneralContinuaAlgCp.RogersPseudoArcHomeoGroupInfiniteDimensional :=
  Iff.rfl

/-- TBE-OP-2714 is TBE-OP-2550: countably paracompact subspaces of `ω₁ × ω₁` are normal. -/
theorem kemotoSmithSzeptycki_iff_encyclopedia :
    RecentProgress3Part2.KemotoSmithSzeptyckiCountablyParacompactSubspaceOmegaOneSquareNormal ↔
      EncyclopediaAndHandbook.CountablyParacompactSubspaceOmegaOneSquareNormal :=
  Iff.rfl

/-- TBE-OP-4616 is TBE-OP-4943: the box product `□ℝ^ω` is countably paracompact. -/
theorem realBoxProductCountablyParacompact_iff :
    FrontierMined.RealBoxProductCountablyParacompact ↔
      FrontierMined.BoxRealPowerCountablyParacompact :=
  Iff.rfl

/-- TBE-OP-4748 is TBE-OP-4942: the box product `□ℝ^ω` is metacompact. -/
theorem realBoxProductMetacompact_iff :
    FrontierMined.RealBoxProductMetacompact ↔ FrontierMined.BoxRealPowerMetacompact :=
  Iff.rfl

/-- TBE-OP-1662 is TBE-OP-1189: a widely connected space carrying a complete metric exists if and
only if a widely connected completely metrizable space does. -/
theorem rudinG3_iff_cook :
    PearlTopologyProceedings2.RudinG3WidelyConnectedCompleteMetricSpace ↔
      HoustonAndNadlerContinua.CookWidelyConnectedCompleteMetricSpace := by
  constructor
  · rintro ⟨X, t, hX, hw⟩
    let := TopologicalSpace.upgradeIsCompletelyMetrizable X
    exact ⟨X, inferInstance, inferInstance, hw⟩
  · rintro ⟨X, m, hX, hw⟩
    exact ⟨X, inferInstance, inferInstance, hw⟩

/-- The two catalogue definitions of a symmetrizable space agree (they list the axioms of a
symmetric in a different order). -/
theorem isSymmetrizableSpace_iff (X : Type*) [TopologicalSpace X] :
    RecentProgress2.IsSymmetrizableSpace X ↔ Opit2Ch18To37.IsSymmetrizableSpace X := by
  constructor
  · exact fun ⟨d, h₁, h₂, h₃, h₄⟩ ↦ ⟨d, h₁, h₃, h₂, h₄⟩
  · exact fun ⟨d, h₁, h₂, h₃, h₄⟩ ↦ ⟨d, h₁, h₃, h₂, h₄⟩

/-- TBE-OP-1290 is TBE-OP-1267: a symmetrizable Dowker space exists. -/
theorem davisSymmetrizableDowker_iff :
    RecentProgress2.DavisSymmetrizableDowkerSpace ↔
      Opit2Ch18To37.DavisSymmetrizableDowkerSpaceZfc := by
  constructor
  · exact fun ⟨X, t, h₁, h₂⟩ ↦ ⟨X, t, h₂, (isSymmetrizableSpace_iff X).1 h₁⟩
  · exact fun ⟨X, t, h₁, h₂⟩ ↦ ⟨X, t, (isSymmetrizableSpace_iff X).2 h₂, h₁⟩

/-- TBE-OP-3366 is TBE-OP-2041: a hereditarily indecomposable metric continuum that is
surjectively homogeneous but not homogeneous exists. -/
theorem lewis170_iff_charatonik :
    PearlTopologyProceedings2.Lewis170MincHiContinuumSurjectivelyHomogeneousNotHomogeneous ↔
      Opit2Ch18To37.CharatonikHereditarilyIndecomposableContinuousHomogeneousNotHomogeneous := by
  constructor
  · exact fun ⟨X, t, h₁, h₂, h₃, h₄⟩ ↦ ⟨X, t, h₁, h₂, h₄, h₃⟩
  · exact fun ⟨X, t, h₁, h₂, h₃, h₄⟩ ↦ ⟨X, t, h₁, h₂, h₄, h₃⟩

/-- TBE-OP-4267 is TBE-OP-0753: both ask for a locally compact Dowker space (posed under
`MA + ¬CH` and under CH respectively, both now stated without the hypothesis). -/
theorem pearlP37_iff_chLocallyCompactDowker :
    PearlTopologyProceedings1.PearlP37MaNotChImpliesLocallyCompactDowker ↔
      SetTheoreticFlagship.ChImpliesLocallyCompactDowker :=
  Iff.rfl

/-- TBE-OP-3695 is TBE-OP-2979: both ask for a first-countable Tychonoff space that is linearly
Lindelöf but not Lindelöf (posed under `2^ℵ_ω = 𝔠` and under `ℵ_ω < 𝔠` respectively, both now
stated without the hypothesis). -/
theorem pavlovTwoPow_iff_pavlovAlephOmega :
    Opit2Ch18To37.PavlovTwoPowAlephOmegaEqCImpliesFirstCountableLinearlyLindelof ↔
      Opit2Ch18To37.PavlovAlephOmegaLtCImpliesFirstCountableLinearlyLindelof :=
  Iff.rfl

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.Equivalences

end
end _Consolidated_019

-- Source: LinearlyLindelofFirstCountableCh.lean
section _Consolidated_020

/-!
# Under CH there is no first-countable linearly Lindelöf non-Lindelöf Tychonoff space

Arhangel'skii and Buzyakova proved that first-countable linearly Lindelöf spaces have at most `𝔠`
points; a linearly Lindelöf space of network weight below `ℵ_ω` is Lindelöf. Under CH this makes
every first-countable linearly Lindelöf Hausdorff space Lindelöf. The main library proves this
directly (`TopologyByExample.LinearlyLindelof.lindelofSpace_of_ch`), which refutes the statement
of TBE-OP-2979 in any model of CH (certified by `TopologyByExample.Forcing.chIndependentOfZFC`).
The statement of TBE-OP-0745 is the negation of that of TBE-OP-2979, so the same theorem proves
TBE-OP-0745 under CH.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LinearlyLindelofFirstCountableCh

/-- TBE-OP-2979: under CH, every first-countable linearly Lindelöf Tychonoff space is Lindelöf, so
the statement fails. -/
theorem not_op2979 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Opit2Ch18To37.PavlovAlephOmegaLtCImpliesFirstCountableLinearlyLindelof := by
  rintro ⟨X, _, _, _, hLL, hnot⟩
  exact hnot (LinearlyLindelof.lindelofSpace_of_ch hCH hLL)

/-- TBE-OP-0745: under CH, every first-countable linearly Lindelöf Tychonoff space is Lindelöf. -/
theorem op0745_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    PearlTopologyProceedings2.OxfordArhangelskiiFirstCountableLinearlyLindelofIsLindelof :=
  fun _ _ _ _ hLL ↦ LinearlyLindelof.lindelofSpace_of_ch hCH hLL

end TopologyByExample.OpenProblems.Solutions.LinearlyLindelofFirstCountableCh

end
end _Consolidated_020
