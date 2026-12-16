/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.SetTheory.Cardinal.Defs
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Maps.OpenQuotient
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Neighborhoods
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Order.WithTop
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.KappaDowker.Bundle01
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.Separation.Bundle01`

Consolidated from 27 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BoundedClosedHausdorff
section _Consolidated_001

/-!
# Hausdorff metric on nonempty bounded closed subsets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Metric TopologicalSpace Bornology
namespace TopologyByExample.BoundedClosedHausdorff

variable (X : Type*) [MetricSpace X]

/-- All nonempty bounded closed subsets, without a compactness assumption. -/
def Space := {s : Closeds X // (s : Set X).Nonempty ∧ IsBounded (s : Set X)}

variable {X}

/-- The underlying subset. -/
def carrier (s : Space X) : Set X := s.val

/-- Hausdorff extended distance is finite on this carrier. -/
theorem finite_distance (s t : Space X) : hausdorffEDist (carrier s) (carrier t) ≠ ⊤ :=
  hausdorffEDist_ne_top_of_nonempty_of_bounded s.property.1 t.property.1
    s.property.2 t.property.2

/-- The restriction of the Hausdorff extended metric to the exact source carrier. -/
instance : EMetricSpace (Space X) := inferInstanceAs (EMetricSpace
  {s : Closeds X // (s : Set X).Nonempty ∧ IsBounded (s : Set X)})

/-- Finiteness makes the restricted extended metric a metric. -/
instance : MetricSpace (Space X) := EMetricSpace.toMetricSpace finite_distance

/-- Its distance is the Hausdorff distance between the underlying sets. -/
theorem dist_eq (s t : Space X) : dist s t = hausdorffDist (carrier s) (carrier t) := rfl

/-- The directed distance between two nonempty bounded closed sets. -/
def directed (s t : Space X) : ℝ := sSup ((fun x ↦ infDist x (carrier t)) '' carrier s)

/-- The directed-distance supremum is over a bounded set. -/
theorem directed_bddAbove (s t : Space X) :
    BddAbove ((fun x ↦ infDist x (carrier t)) '' carrier s) := by
  refine ⟨hausdorffDist (carrier s) (carrier t), ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  exact infDist_le_hausdorffDist_of_mem hx (finite_distance s t)

/-- Each point-to-set distance is bounded by the directed distance. -/
theorem infDist_le_directed (s t : Space X) {x : X} (hx : x ∈ carrier s) :
    infDist x (carrier t) ≤ directed s t :=
  le_csSup (directed_bddAbove s t) ⟨x, hx, rfl⟩

/-- The directed distance is nonnegative. -/
theorem directed_nonneg (s t : Space X) : 0 ≤ directed s t := by
  obtain ⟨x, hx⟩ := s.property.1
  exact infDist_nonneg.trans (infDist_le_directed s t hx)

/-- Each directed distance is bounded by Hausdorff distance. -/
theorem directed_le_distance (s t : Space X) : directed s t ≤ dist s t := by
  apply csSup_le (s.property.1.image _)
  rintro _ ⟨x, hx, rfl⟩
  exact infDist_le_hausdorffDist_of_mem hx (finite_distance s t)

/-- The metric is exactly the maximum of the two directed distances. -/
theorem dist_eq_max (s t : Space X) : dist s t = max (directed s t) (directed t s) := by
  apply le_antisymm
  · apply hausdorffDist_le_of_infDist ((directed_nonneg s t).trans (le_max_left _ _))
    · intro x hx
      exact (infDist_le_directed s t hx).trans (le_max_left _ _)
    · intro x hx
      exact (infDist_le_directed t s hx).trans (le_max_right _ _)
  · exact max_le (directed_le_distance s t)
      (by simpa only [dist_comm] using directed_le_distance t s)

/-- Point-to-set distance has the exact infimum formula. -/
theorem infDist_formula (x : X) (s : Space X) :
    infDist x (carrier s) = ⨅ y : carrier s, dist x y := infDist_eq_iInf

/-- The complete supremum-of-infima formula for the source metric. -/
theorem dist_formula (s t : Space X) :
    dist s t = max
      (sSup ((fun x : X ↦ ⨅ y : carrier t, dist x (y : X)) '' carrier s))
      (sSup ((fun y : X ↦ ⨅ x : carrier s, dist y (x : X)) '' carrier t)) := by
  simp only [dist_eq_max, directed, infDist_eq_iInf]

/-- An empty ambient space has an empty hyperspace. -/
instance [IsEmpty X] : IsEmpty (Space X) := ⟨fun s ↦ by
  obtain ⟨x, _⟩ := s.property.1
  exact isEmptyElim x⟩

end TopologyByExample.BoundedClosedHausdorff

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClosedImageNormality
section _Consolidated_002

/-!
# Normality of closed images and restrictions of compact maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed continuous surjection from a normal space has normal codomain. -/
theorem normalSpace_of_closed_continuous_surjective [NormalSpace X]
    {f : X → Y} (hc : Continuous f) (hf : IsClosedMap f) (hs : Function.Surjective f) :
    NormalSpace Y := by
  refine ⟨fun S T hS hT hd ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hSU, hTV, hUV⟩ :=
    normal_separation (hS.preimage hc) (hT.preimage hc) (hd.preimage f)
  refine ⟨kernImage f U, kernImage f V, (isClosedMap_iff_kernImage.mp hf) hU,
    (isClosedMap_iff_kernImage.mp hf) hV, ?_, ?_, ?_⟩
  · intro y hy x hxy
    exact hSU (by simpa only [mem_preimage, hxy] using hy)
  · intro y hy x hxy
    exact hTV (by simpa only [mem_preimage, hxy] using hy)
  · apply disjoint_left.mpr
    intro y hyU hyV
    obtain ⟨x, rfl⟩ := hs y
    exact Set.disjoint_left.mp hUV (hyU rfl) (hyV rfl)

/-- Restricting a closed map to the inverse image of any target subspace stays closed. -/
theorem isClosedMap_restrictPreimage {f : X → Y} (hf : IsClosedMap f) (S : Set Y) :
    IsClosedMap (S.restrictPreimage f) := by
  intro C hC
  obtain ⟨D, hD, rfl⟩ := IsInducing.subtypeVal.isClosed_iff.mp hC
  have he : S.restrictPreimage f '' (Subtype.val ⁻¹' D) = Subtype.val ⁻¹' (f '' D) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.val, hx, rfl⟩
    · rintro ⟨x, hx, hxy⟩
      exact ⟨⟨x, by simpa only [mem_preimage, hxy] using y.property⟩, hx, Subtype.ext hxy⟩
  rw [he]
  exact (hf D hD).preimage continuous_subtypeVal

/-- Restricting a continuous compact-domain map to a target subspace is proper. -/
theorem isProperMap_restrictPreimage_of_compact [CompactSpace X] [T2Space Y]
    {f : X → Y} (hf : Continuous f) (S : Set Y) : IsProperMap (S.restrictPreimage f) := by
  apply isProperMap_iff_isClosedMap_and_compact_fibers.mpr
  refine ⟨hf.restrictPreimage, isClosedMap_restrictPreimage hf.isClosedMap S, ?_⟩
  intro y
  have hK : IsCompact (f ⁻¹' {y.val}) := (isClosed_singleton.preimage hf).isCompact
  have hs : f ⁻¹' {y.val} ⊆ range (Subtype.val : ↥(f ⁻¹' S) → X) := by
    intro x hx
    exact ⟨⟨x, by simpa only [mem_preimage, (show f x = y.val from hx)] using y.property⟩, rfl⟩
  convert IsInducing.subtypeVal.isCompact_preimage' hK hs using 1
  ext x
  simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
  rfl

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CollectionwiseNormal
section _Consolidated_003

/-!
# Collectionwise normality and point-star refinements

Collectionwise normality expands discrete closed families into disjoint open
families. The class uses a set of subsets to avoid fixing an index universe;
the main expansion theorem accepts an arbitrary indexed family. Open point-star
refinements give these expansions without additional separation hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- Every discrete closed family admits pairwise disjoint open expansions. -/
class CollectionwiseNormalSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Expand a family represented by its distinct subsets. -/
  expand : ∀ S : Set (Set X), (∀ s ∈ S, IsClosed s) →
    IsDiscreteFamily (fun s : S ↦ s.val) →
    ∃ U : S → Set X, (∀ s, IsOpen (U s)) ∧ (∀ s, s.val ⊆ U s) ∧
      Pairwise (fun s t ↦ Disjoint (U s) (U t))

variable {X : Type*} [TopologicalSpace X]

/-- Reindexing a discrete family by its distinct sets preserves discreteness. -/
theorem IsDiscreteFamily.on_range {ι : Type*} {H : ι → Set X} (hH : IsDiscreteFamily H) :
    IsDiscreteFamily (fun s : range H ↦ s.val) := by
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := hH x
  refine ⟨U, hUo, hxU, ?_⟩
  intro s t hs ht
  obtain ⟨i, hi⟩ := s.property
  obtain ⟨j, hj⟩ := t.property
  have he := hU i j (hi ▸ hs) (hj ▸ ht)
  apply Subtype.ext
  rw [← hi, ← hj, he]

/-- Collectionwise normality expands discrete closed families in any index universe. -/
theorem CollectionwiseNormalSpace.disjoint_open_expansion [CollectionwiseNormalSpace X]
    {ι : Type*} (H : ι → Set X) (hHc : ∀ i, IsClosed (H i)) (hH : IsDiscreteFamily H) :
    ∃ U : ι → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, H i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  classical
  obtain ⟨V, hVo, hHV, hVV⟩ := CollectionwiseNormalSpace.expand (range H)
    (fun s ⟨i, hi⟩ ↦ hi ▸ hHc i) hH.on_range
  let U (i : ι) : Set X := if (H i).Nonempty then V ⟨H i, mem_range_self i⟩ else ∅
  refine ⟨U, ?_, ?_, ?_⟩
  · intro i
    dsimp [U]
    split_ifs
    · exact hVo _
    · exact isOpen_empty
  · intro i x hx
    exact (show U i = V ⟨H i, mem_range_self i⟩ from ite_eq_left ⟨x, hx⟩) ▸ hHV _ hx
  · intro i j hij
    dsimp [U]
    split_ifs with hi hj
    · apply hVV
      intro he
      have he' : H i = H j := congrArg Subtype.val he
      obtain ⟨x, hx⟩ := hi
      exact disjoint_left.1 (hH.pairwiseDisjoint hij) hx (he' ▸ hx)
    all_goals simp

/-- Point-star refinements expand every discrete family, even without closedness. -/
theorem FullyT4Space.disjoint_open_expansion [FullyT4Space X]
    {ι : Type*} (H : ι → Set X) (hH : IsDiscreteFamily H) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, H i ⊆ W i) ∧
      Pairwise (fun i j ↦ Disjoint (W i) (W j)) := by
  classical
  choose U hUo hxU hU using hH
  have hcover : ⋃₀ range U = univ := by
    rw [sUnion_range, iUnion_eq_univ_iff]
    exact fun x ↦ ⟨x, hxU x⟩
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (forall_mem_range.2 hUo) hcover
  let W (i : ι) := ⋃₀ {v ∈ V | (v ∩ H i).Nonempty}
  refine ⟨W, fun i ↦ isOpen_sUnion fun v hv ↦ hVo v hv.1, ?_, ?_⟩
  · intro i x hxi
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ x)
    exact mem_sUnion.2 ⟨v, ⟨hv, x, hxv, hxi⟩, hxv⟩
  · intro i j hij
    apply disjoint_left.2
    intro x hxi hxj
    obtain ⟨v, ⟨hv, a, hav, hai⟩, hxv⟩ := mem_sUnion.1 hxi
    obtain ⟨w, ⟨hw, b, hbw, hbj⟩, hxw⟩ := mem_sUnion.1 hxj
    obtain ⟨_, ⟨y, rfl⟩, hsub⟩ := hstar x
    exact hij (hU y i j ⟨a, hsub v hv hxv hav, hai⟩ ⟨b, hsub w hw hxw hbw, hbj⟩)

instance (priority := 100) FullyT4Space.collectionwiseNormalSpace [FullyT4Space X] :
    CollectionwiseNormalSpace X where
  expand S _ hS := FullyT4Space.disjoint_open_expansion (fun s : S ↦ s.val) hS

instance (priority := 100) CollectionwiseNormalSpace.normalSpace [CollectionwiseNormalSpace X] :
    NormalSpace X where
  normal A B hA hB hAB := by
    let H : Bool → Set X := fun i ↦ if i then B else A
    have hpair : Pairwise (fun i j ↦ Disjoint (H i) (H j)) := by
      intro i j hij
      cases i <;> cases j
      · exact False.elim (hij rfl)
      · exact hAB
      · exact hAB.symm
      · exact False.elim (hij rfl)
    have hclosed : ∀ J : Set Bool, IsClosed (⋃ i ∈ J, H i) := by
      intro J
      have h : IsClosed (⋃ i : J, H i.val) := isClosed_iUnion_of_finite (fun i ↦ by
        cases i.val <;> assumption)
      simpa only [iUnion_subtype] using h
    have hdisc := isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion hpair hclosed
    obtain ⟨U, hUo, hHU, hUU⟩ := CollectionwiseNormalSpace.disjoint_open_expansion H
      (fun i ↦ by cases i <;> assumption) hdisc
    exact ⟨U false, U true, hUo false, hUo true, hHU false, hHU true, hUU (by decide)⟩

/-- Every paracompact Hausdorff space is collectionwise normal. -/
theorem collectionwiseNormalSpace_of_paracompactSpace [ParacompactSpace X] [T2Space X] :
    CollectionwiseNormalSpace X := by
  let := fullyT4Space_of_normalSpace_of_paracompactSpace (X := X)
  infer_instance

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompletelyMetrizableUnion
section _Consolidated_004

/-!
# Completely metrizable subspaces and unions

A completely metrizable subspace of a metrizable space is a `Gδ` set (one direction of
Alexandrov's and Mazurkiewicz's characterisation; `IsGδ.isCompletelyMetrizableSpace` in Mathlib
is the other, for a completely metrizable ambient space). We prove it for the range of an
embedding: fix a compatible metric on the ambient space and a complete compatible metric on the
subspace; the points of the closure of the range having, for every `n`, a neighbourhood whose
trace on the range has diameter less than `1 / (n + 1)` in the complete metric form a `Gδ` set,
and it is the range, since a point of it is the limit of a Cauchy sequence of the subspace.

Consequently a metrizable space that is the union of two completely metrizable subspaces is
completely metrizable: both are `Gδ` sets in the completion of a compatible metric, hence so is
their union, the space itself.

## Main statements

* `TopologyByExample.isGδ_range_of_isEmbedding`: the range of an embedding of a completely
  metrizable space into a metrizable space is a `Gδ` set.
* `TopologyByExample.isGδ_of_isCompletelyMetrizableSpace`: a completely metrizable subspace of a
  metrizable space is a `Gδ` set.
* `TopologyByExample.isCompletelyMetrizableSpace_of_union_eq_univ`: a metrizable space that is
  the union of two completely metrizable subspaces is completely metrizable.

## Tags

completely metrizable, topologically complete, Gδ set, completion

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The range of an embedding of a completely metrizable space into a metrizable space is a `Gδ`
set. -/
theorem isGδ_range_of_isEmbedding [MetrizableSpace Y] [IsCompletelyMetrizableSpace Z] {f : Z → Y}
    (hf : IsEmbedding f) : IsGδ (range f) := by
  let := metrizableSpaceMetric Y
  let := upgradeIsCompletelyMetrizable Z
  -- the points with a neighbourhood whose trace on the range is small in the complete metric
  set U : ℕ → Set Y := fun n ↦ {y | ∃ V, IsOpen V ∧ y ∈ V ∧
    ∀ a b, f a ∈ V → f b ∈ V → dist a b < ((n : ℝ) + 1)⁻¹}
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_iff_forall_mem_open.2 fun y ⟨V, hVo, hyV, hV⟩ ↦
    ⟨V, fun y' hy' ↦ ⟨V, hVo, hy', hV⟩, hVo, hyV⟩
  have hG : IsGδ (closure (range f) ∩ ⋂ n, U n) :=
    isClosed_closure.isGδ.inter (.iInter_of_isOpen hUo)
  convert hG using 1
  refine Subset.antisymm (subset_inter subset_closure ?_) fun y ⟨hyc, hyU⟩ ↦ ?_
  · rintro _ ⟨z, rfl⟩
    refine mem_iInter.2 fun n ↦ ?_
    set r : ℝ := ((n : ℝ) + 1)⁻¹ / 2
    have hr : 0 < r := by positivity
    obtain ⟨V, hVo, hV⟩ := hf.isInducing.isOpen_iff.1 (isOpen_ball (x := z) (ε := r))
    have hzV : z ∈ f ⁻¹' V := by rw [hV]; exact mem_ball_self hr
    refine ⟨V, hVo, hzV, fun a b ha hb ↦ ?_⟩
    have ha' : a ∈ ball z r := by rw [← hV]; exact ha
    have hb' : b ∈ ball z r := by rw [← hV]; exact hb
    calc dist a b ≤ dist a z + dist b z := dist_triangle_right a b z
      _ < r + r := add_lt_add ha' hb'
      _ = ((n : ℝ) + 1)⁻¹ := add_halves _
  · choose V hVo hyV hV using mem_iInter.1 hyU
    set W : ℕ → Set Y := fun n ↦ (⋂ i ≤ n, V i) ∩ ball y ((n : ℝ) + 1)⁻¹
    have hW : ∀ n, (W n ∩ range f).Nonempty := fun n ↦
      mem_closure_iff.1 hyc _ (((finite_le_nat n).isOpen_biInter fun i _ ↦ hVo i).inter
        isOpen_ball) ⟨mem_iInter₂.2 fun i _ ↦ hyV i, mem_ball_self (by positivity)⟩
    choose w hwW z hz using hW
    have hzW : ∀ n, f (z n) ∈ W n := fun n ↦ (hz n).symm ▸ hwW n
    -- `f ∘ z` tends to `y`
    have hy : Tendsto (f ∘ z) atTop (𝓝 y) := by
      refine tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ ↦ dist_nonneg)
        (fun n ↦ ?_) tendsto_one_div_add_atTop_nhds_zero_nat)
      simpa [one_div] using (mem_ball.1 (hzW n).2).le
    -- `z` is a Cauchy sequence in the complete metric
    have hcauchy : CauchySeq z := by
      refine Metric.cauchySeq_iff.2 fun ε hε ↦ ?_
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N, fun m hm n hn ↦ ?_⟩
      have hVN : ∀ k ≥ N, f (z k) ∈ V N := fun k hk ↦ mem_iInter₂.1 (hzW k).1 N hk
      exact (hV N _ _ (hVN m hm) (hVN n hn)).trans (by simpa using hN)
    obtain ⟨a, ha⟩ := cauchySeq_tendsto_of_complete hcauchy
    exact ⟨a, tendsto_nhds_unique ((hf.continuous.tendsto a).comp ha) hy⟩

/-- A completely metrizable subspace of a metrizable space is a `Gδ` set. -/
theorem isGδ_of_isCompletelyMetrizableSpace [MetrizableSpace Y] {A : Set Y}
    [IsCompletelyMetrizableSpace A] : IsGδ A := by
  simpa using isGδ_range_of_isEmbedding (IsEmbedding.subtypeVal (p := (· ∈ A)))

/-- A metrizable space that is the union of two completely metrizable subspaces is completely
metrizable. -/
theorem isCompletelyMetrizableSpace_of_union_eq_univ [MetrizableSpace X] {A B : Set X}
    [IsCompletelyMetrizableSpace A] [IsCompletelyMetrizableSpace B] (hAB : A ∪ B = univ) :
    IsCompletelyMetrizableSpace X := by
  let := metrizableSpaceMetric X
  have he : IsEmbedding ((↑) : X → UniformSpace.Completion X) :=
    UniformSpace.Completion.isUniformEmbedding_coe X |>.isEmbedding
  have hG : IsGδ (range ((↑) : X → UniformSpace.Completion X)) := by
    have hA := isGδ_range_of_isEmbedding (he.comp (IsEmbedding.subtypeVal (p := (· ∈ A))))
    have hB := isGδ_range_of_isEmbedding (he.comp (IsEmbedding.subtypeVal (p := (· ∈ B))))
    convert hA.union hB using 1
    rw [range_comp, range_comp, Subtype.range_coe, Subtype.range_coe, ← image_union, hAB,
      image_univ]
  have := hG.isCompletelyMetrizableSpace
  exact (Homeomorph.isCompletelyMetrizableSpace_iff he.toHomeomorph).2 this

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompletelyNormalCoherent
section _Consolidated_005

/-!
# Completely normal spaces are coherent

A space is *coherent* if the intersection of two compact saturated sets is compact. This holds
whenever any two points that cannot be separated by disjoint open sets are comparable in the
specialisation preorder: an ultrafilter on the intersection `K₁ ∩ K₂` converges to a point `a` of
`K₁` and to a point `b` of `K₂`, so `a` and `b` have no disjoint neighbourhoods; they are then
comparable, and the larger of the two lies in both sets because each is saturated.

The hypothesis holds in a completely normal space (two incomparable points form a pair of
separated singletons) and in an R₁ space. No separation axiom is assumed: a completely normal space
here need not be T₁.

## Main statements

* `TopologyByExample.CoherentSpace.of_specLE_or_specLE`: a space in which points without disjoint
  neighbourhoods are comparable in the specialisation preorder is coherent.
* `TopologyByExample.CompletelyNormalSpace.coherentSpace`: a completely normal space is coherent.
* `TopologyByExample.R1Space.coherentSpace`: an R₁ space is coherent.

## Tags

coherent, completely normal, compact saturated, specialisation preorder

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If any two points without disjoint neighbourhoods are comparable in the specialisation
preorder, then the intersection of two compact saturated sets is compact. -/
theorem CoherentSpace.of_specLE_or_specLE
    (h : ∀ a b : X, ¬Disjoint (𝓝 a) (𝓝 b) → SpecLE a b ∨ SpecLE b a) : CoherentSpace X := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ isCompact_iff_ultrafilter_le_nhds.2 fun f hf ↦ ?_⟩
  obtain ⟨a, ha, hfa⟩ :=
    hK₁.ultrafilter_le_nhds f (hf.trans (principal_mono.2 inter_subset_left))
  obtain ⟨b, hb, hfb⟩ :=
    hK₂.ultrafilter_le_nhds f (hf.trans (principal_mono.2 inter_subset_right))
  have hab : ¬Disjoint (𝓝 a) (𝓝 b) := fun hd ↦ f.neBot.ne (le_bot_iff.1 (hd hfa hfb))
  rcases h a b hab with h' | h'
  · exact ⟨b, ⟨isSaturated_iff_forall_specLE.1 hS₁ a ha b h', hb⟩, hfb⟩
  · exact ⟨a, ⟨ha, isSaturated_iff_forall_specLE.1 hS₂ b hb a h'⟩, hfa⟩

/-- A completely normal space is coherent. No separation axiom is assumed. -/
instance (priority := 100) CompletelyNormalSpace.coherentSpace [CompletelyNormalSpace X] :
    CoherentSpace X := by
  refine CoherentSpace.of_specLE_or_specLE fun a b hab ↦ ?_
  by_contra hcon
  rw [not_or] at hcon
  refine hab ?_
  have hd : Disjoint (𝓝ˢ ({a} : Set X)) (𝓝ˢ ({b} : Set X)) :=
    CompletelyNormalSpace.completely_normal (disjoint_singleton_right.2 hcon.2)
      (disjoint_singleton_left.2 hcon.1)
  simpa only [nhdsSet_singleton] using hd

/-- An R₁ space is coherent. -/
theorem R1Space.coherentSpace [R1Space X] : CoherentSpace X :=
  CoherentSpace.of_specLE_or_specLE fun a b hab ↦
    (specializes_or_disjoint_nhds a b).elim (fun h ↦ Or.inr (specLE_iff_specializes.2 h))
      fun h ↦ (hab h).elim

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CountablyCompactFullNormality
section _Consolidated_006

/-!
# Point-star refinements in countably compact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- Countably compact fully T₄ spaces are compact, without separation assumptions. -/
theorem compactSpace_of_countablyCompactSpace_of_fullyT4Space
    {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X] [FullyT4Space X] :
    CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (forall_mem_range.mpr hUo) (by rw [sUnion_range]; exact univ_subset_iff.mp hU)
  have hchoice : ∀ x, ∃ i, ∀ v ∈ V, x ∈ v → v ⊆ U i := by
    intro x
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hstar x
    exact ⟨i, hi⟩
  choose f hf using hchoice
  by_contra! h
  have hx : ∀ s : Finset _, ∃ x, ∀ i ∈ s, x ∉ U i := by
    intro s
    obtain ⟨x, _, hx⟩ := Set.not_subset.mp (h s)
    exact ⟨x, by simpa using hx⟩
  choose x hx using hx
  let F : ℕ → Finset _ := Nat.rec ∅ (fun _ s ↦ insert (f (x s)) s)
  have hstep : ∀ n, F (n + 1) = insert (f (x (F n))) (F n) := fun _ ↦ rfl
  have hmono : Monotone F := monotone_nat_of_le_succ fun n ↦ by
    rw [hstep]; exact Finset.subset_insert _ _
  have honce : ∀ v ∈ V, ∀ m n, m < n → x (F m) ∈ v → x (F n) ∉ v := by
    intro v hv m n hmn hm hn
    apply hx (F n) (f (x (F m)))
    · apply hmono (Nat.succ_le_of_lt hmn)
      rw [hstep]
      exact Finset.mem_insert_self _ _
    · exact hf _ v hv hm hn
  obtain ⟨a, _, ha⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt
    (fun n ↦ x (F n)) (Filter.Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨v, hv, hav⟩ := mem_sUnion.mp (hV ▸ mem_univ a)
  have hfreq := ha.frequently ((hVo v hv).mem_nhds hav)
  rw [Nat.frequently_atTop_iff_infinite] at hfreq
  apply hfreq
  apply Set.Subsingleton.finite
  intro m hm n hn
  exact le_antisymm (le_of_not_gt fun h ↦ honce v hv n m h hn hm)
    (le_of_not_gt fun h ↦ honce v hv m n h hm hn)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CountablyCompactRegular
section _Consolidated_007

/-!
# First countable, countably compact Hausdorff spaces are regular

Let `x` be a point with a countable neighbourhood base `u 0 ⊇ u 1 ⊇ ⋯` and let `K` be a countably
compact set such that `x` can be separated by disjoint neighbourhoods from
every point of `K` (for instance, in a Hausdorff space). Then `x` and `K` have disjoint
neighbourhoods. Indeed, otherwise every closure `closure (u n)` meets `K`, say at `y n`; the
sequence `y` has a cluster point `z ∈ K`; if `V ∋ x` and `W ∋ z` are disjoint neighbourhoods, with
`W` open, and `u m ⊆ V`, then `closure (u m)` misses `W`, so `y n ∉ W` for all `n ≥ m`,
contradicting that `z` is a cluster point of `y`.

Applied to closed sets, which are countably compact in a countably compact space, this shows that
a first countable, countably compact Hausdorff space is regular.

Nothing beyond the separation of `x` from the points of `K` is used: the argument assumes no
regularity, and Hausdorffness only through the hypothesis that `x` and each point of `K` have
disjoint neighbourhoods. First countability is needed only at `x`.

## Main statements

* `IsCountablyCompact.disjoint_nhdsSet_nhds_of_forall_disjoint`: the general separation of a point
  with countably generated neighbourhood filter from a countably compact set.
* `IsCountablyCompact.disjoint_nhdsSet_nhds`: the same in a Hausdorff space.
* `TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace`: a first
  countable, countably compact Hausdorff space is regular.

## Tags

countably compact, first countable, regular, Hausdorff

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology

variable {X : Type*} [TopologicalSpace X]

/-- Let `x` have a countably generated neighbourhood filter and let `K` be a countably compact set
such that `x` and each point of `K` have disjoint neighbourhoods (so, in particular, `x ∉ K`).
Then `x` and `K` have disjoint neighbourhoods. -/
theorem IsCountablyCompact.disjoint_nhdsSet_nhds_of_forall_disjoint {K : Set X}
    (hK : IsCountablyCompact K) {x : X} [(𝓝 x).IsCountablyGenerated]
    (h : ∀ y ∈ K, Disjoint (𝓝 x) (𝓝 y)) : Disjoint (𝓝ˢ K) (𝓝 x) := by
  obtain ⟨u, hu⟩ := (𝓝 x).exists_antitone_basis
  by_contra hd
  -- Every `closure (u n)` meets `K`.
  have hmeet : ∀ n, (closure (u n) ∩ K).Nonempty := by
    intro n
    rw [← not_disjoint_iff_nonempty_inter]
    intro he
    have hK' : (closure (u n))ᶜ ∈ 𝓝ˢ K :=
      isClosed_closure.isOpen_compl.mem_nhdsSet.2 fun y hy hyc ↦ he.ne_of_mem hyc hy rfl
    exact hd (disjoint_of_disjoint_of_mem
      (disjoint_compl_left.mono_right subset_closure) hK' (hu.mem n))
  choose y hy using hmeet
  obtain ⟨z, hzK, hz⟩ := hK.seq_clusterPt y (Eventually.of_forall fun n ↦ (hy n).2)
  have hxz : Disjoint (𝓝 x) (𝓝 z) := h z hzK
  obtain ⟨V, hV, W, hW, hVW⟩ := Filter.disjoint_iff.1 hxz
  obtain ⟨m, hm⟩ := hu.toHasBasis.mem_iff.1 hV
  -- `closure (u m)` misses the open neighbourhood `interior W` of `z`.
  have hcl : Disjoint (closure (u m)) (interior W) :=
    ((hVW.mono_left (hm.2)).mono_right interior_subset).closure_left isOpen_interior
  obtain ⟨n, hnW, hmn⟩ :=
    ((hz.frequently (interior_mem_nhds.2 hW)).and_eventually (eventually_ge_atTop m)).exists
  exact hcl.ne_of_mem (closure_mono (hu.antitone hmn) (hy n).1) hnW rfl

/-- In a Hausdorff space, a point `x` with a countably generated neighbourhood filter and a
countably compact set `K` not containing it have disjoint neighbourhoods. -/
theorem IsCountablyCompact.disjoint_nhdsSet_nhds [T2Space X] {K : Set X}
    (hK : IsCountablyCompact K) {x : X} [(𝓝 x).IsCountablyGenerated] (hx : x ∉ K) :
    Disjoint (𝓝ˢ K) (𝓝 x) :=
  hK.disjoint_nhdsSet_nhds_of_forall_disjoint fun _ hy ↦
    disjoint_nhds_nhds.2 fun h ↦ hx (h ▸ hy)

namespace TopologyByExample

/-- A first countable, countably compact Hausdorff space is regular. -/
theorem regularSpace_of_firstCountableTopology_of_countablyCompactSpace [FirstCountableTopology X]
    [CountablyCompactSpace X] [T2Space X] : RegularSpace X :=
  ⟨fun hs hx ↦ hs.isCountablyCompact.disjoint_nhdsSet_nhds hx⟩

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CountablyParacompactSeparation
section _Consolidated_008

/-!
# Separating closed discrete sets in countably paracompact spaces

In a Hausdorff countably paracompact space every countable closed discrete set is separated by
pairwise disjoint open sets. Combined with Fleissner's form of Jones's lemma
(`IsClosed.not_countablyParacompactSpace_of_continuum_le_mk`: a closed discrete subset of a
separable countably paracompact space has cardinality less than `𝔠`), this shows that under the
continuum hypothesis every closed discrete subset of a separable Hausdorff countably paracompact
space is countable and separated.

## Main statements

* `TopologyByExample.CountablyParacompactSpace.exists_pairwise_disjoint_of_countable`: a countable
  closed discrete set in a Hausdorff countably paracompact space is separated.
* `IsClosed.mk_lt_continuum_of_countablyParacompactSpace`: a closed discrete subset of a separable
  countably paracompact space has cardinality less than `𝔠`.
* `TopologyByExample.CountablyParacompactSpace.exists_pairwise_disjoint_of_separableSpace_of_ch`:
  under `𝔠 = ℵ₁`, every closed discrete subset of a separable Hausdorff countably paracompact space
  is separated.

## Tags

countably paracompact, collectionwise Hausdorff, closed discrete, continuum hypothesis

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

universe u

variable {X : Type u} [TopologicalSpace X]

/-- **Fleissner's lemma.** A closed discrete subset of a separable countably paracompact space has
cardinality less than `𝔠`. -/
theorem IsClosed.mk_lt_continuum_of_countablyParacompactSpace [SeparableSpace X]
    [TopologyByExample.CountablyParacompactSpace X] {s : Set X} (hs : IsClosed s)
    [DiscreteTopology s] : #s < 𝔠 :=
  lt_of_not_ge fun h ↦ hs.not_countablyParacompactSpace_of_continuum_le_mk h inferInstance

namespace TopologyByExample.CountablyParacompactSpace

/-- In a Hausdorff countably paracompact space a countable closed discrete set `s` is separated by
pairwise disjoint open sets.

Number the points of `s` injectively by `e : s → ℕ`. The closed sets `Fₙ = {z | n ≤ e z}` decrease
to the empty set, so they enlarge to decreasing open sets `Gₙ` whose closures have empty
intersection; pick `m z` with `z ∉ cl G (m z)`, so that `e z < m z`. The neighbourhood of `z` is
`G (e z)` minus `cl G (m z)`, cut down by Hausdorff separations from the finitely many `w` with
`e w < m z`. Two such neighbourhoods are disjoint: if `m z ≤ e w` the one of `w` lies in `G (m z)`,
symmetrically if `m w ≤ e z`, and otherwise the Hausdorff separations of `z` and `w` were used. -/
theorem exists_pairwise_disjoint_of_countable [T2Space X] [CountablyParacompactSpace X]
    {s : Set X} (hs : IsClosed s) [DiscreteTopology s] (hc : s.Countable) :
    ∃ U : s → Set X, (∀ z, IsOpen (U z) ∧ (z : X) ∈ U z) ∧ Pairwise (Disjoint on U) := by
  classical
  have : Countable s := hc.to_subtype
  obtain ⟨e, he⟩ := exists_injective_nat s
  let F : ℕ → Set X := fun n ↦ Subtype.val '' {z : s | n ≤ e z}
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ hs.isClosedMap_subtypeVal _ (isClosed_discrete _)
  have hFa : Antitone F := fun a b hab ↦ image_mono fun z hz ↦ hab.trans hz
  have hF : ⋂ n, F n = ∅ := eq_empty_of_forall_notMem fun y hy ↦ by
    obtain ⟨z, -, rfl⟩ := mem_iInter.1 hy 0
    obtain ⟨z', hz', hzz⟩ := mem_iInter.1 hy (e z + 1)
    obtain rfl := Subtype.val_injective hzz
    exact Nat.not_succ_le_self _ hz'
  obtain ⟨G, hGo, hFG, hGa, hG⟩ := exists_open_iInter_closure_eq_empty hFc hFa hF
  have hzG : ∀ z : s, (z : X) ∈ G (e z) := fun z ↦ hFG _ ⟨z, le_refl (e z), rfl⟩
  have hm : ∀ z : s, ∃ n, (z : X) ∉ closure (G n) := fun z ↦ by
    by_contra! h
    exact (eq_empty_iff_forall_notMem.1 hG) z (mem_iInter.2 h)
  choose m hm using hm
  have hem : ∀ z : s, e z < m z := fun z ↦ lt_of_not_ge fun h ↦
    hm z (subset_closure (hGa h (hzG z)))
  -- symmetric Hausdorff separations
  have hsep : ∀ z w : s, z ≠ w → ∃ u v : Set X, IsOpen u ∧ IsOpen v ∧ (z : X) ∈ u ∧
      (w : X) ∈ v ∧ Disjoint u v := fun z w hzw ↦
    t2_separation (Subtype.val_injective.ne hzw)
  choose! u v hu hv hzu hwv huv using hsep
  let H : s → s → Set X := fun z w ↦ u z w ∩ v w z
  have hHo : ∀ z w, z ≠ w → IsOpen (H z w) := fun z w h ↦ (hu z w h).inter (hv w z h.symm)
  have hHm : ∀ z w, z ≠ w → (z : X) ∈ H z w := fun z w h ↦ ⟨hzu z w h, hwv w z h.symm⟩
  have hHd : ∀ z w, z ≠ w → Disjoint (H z w) (H w z) := fun z w h ↦
    ((huv z w h).mono inter_subset_left inter_subset_right)
  let S : s → Set s := fun z ↦ {w | e w < m z ∧ w ≠ z}
  have hS : ∀ z, (S z).Finite := fun z ↦
    ((Set.finite_lt_nat (m z)).preimage he.injOn).subset fun w hw ↦ hw.1
  let U : s → Set X := fun z ↦ (G (e z) ∩ (closure (G (m z)))ᶜ) ∩ ⋂ w ∈ S z, H z w
  refine ⟨U, fun z ↦ ⟨?_, ?_⟩, fun z w hzw ↦ ?_⟩
  · exact ((hGo _).inter isClosed_closure.isOpen_compl).inter
      ((hS z).isOpen_biInter fun w hw ↦ hHo z w hw.2.symm)
  · exact ⟨⟨hzG z, hm z⟩, mem_iInter₂.2 fun w hw ↦ hHm z w hw.2.symm⟩
  · have hUG : ∀ z, U z ⊆ G (e z) := fun z ↦ inter_subset_left.trans inter_subset_left
    have hUc : ∀ z, U z ⊆ (closure (G (m z)))ᶜ := fun z ↦
      inter_subset_left.trans inter_subset_right
    by_cases h1 : m z ≤ e w
    · exact Disjoint.mono_left (hUc z) (disjoint_compl_left.mono_right
        ((hUG w).trans ((hGa h1).trans subset_closure)))
    by_cases h2 : m w ≤ e z
    · exact Disjoint.mono_right (hUc w) (disjoint_compl_left.mono_right
        ((hUG z).trans ((hGa h2).trans subset_closure))).symm
    have hw : w ∈ S z := ⟨lt_of_not_ge h1, hzw.symm⟩
    have hz : z ∈ S w := ⟨lt_of_not_ge h2, hzw⟩
    exact (hHd z w hzw).mono (inter_subset_right.trans (biInter_subset_of_mem hw))
      (inter_subset_right.trans (biInter_subset_of_mem hz))

/-- **Fleissner's theorem under `CH`.** Under the continuum hypothesis, every closed discrete
subset of a separable Hausdorff countably paracompact space is countable (by Fleissner's lemma) and
therefore separated by pairwise disjoint open sets. -/
theorem exists_pairwise_disjoint_of_separableSpace_of_ch [SeparableSpace X] [T2Space X]
    [CountablyParacompactSpace X] (hCH : Cardinal.continuum.{u} = ℵ₁) {s : Set X} (hs : IsClosed s)
    [DiscreteTopology s] :
    ∃ U : s → Set X, (∀ z, IsOpen (U z) ∧ (z : X) ∈ U z) ∧ Pairwise (Disjoint on U) :=
  exists_pairwise_disjoint_of_countable hs
    (le_aleph0_iff_set_countable.1 (lt_aleph_one_iff.1
      (hCH ▸ hs.mk_lt_continuum_of_countablyParacompactSpace)))

end TopologyByExample.CountablyParacompactSpace

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.Dowker
section _Consolidated_009

/-!
# Perfectly normal spaces are countably paracompact

We prove the converse of
`TopologyByExample.CountablyParacompactSpace.exists_open_iInter_closure_eq_empty` (Ishikawa's
characterisation): a space in which every decreasing sequence of closed sets with empty
intersection can be enlarged to a sequence of open sets whose closures have empty intersection is
countably paracompact. From it we deduce Dowker's theorem that a perfectly normal space is
countably paracompact. Perfect normality here is Mathlib's `PerfectlyNormalSpace` (normal, with
every closed set a `Gδ`); no separation axiom is assumed.

## Main statements

* `TopologyByExample.countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty` and
  `TopologyByExample.countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty`: Ishikawa's
  characterisation of countable paracompactness.
* `TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace`: a perfectly normal space
  is countably paracompact.

## Tags

countably paracompact, perfectly normal, Dowker, Ishikawa

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- **Ishikawa's criterion.** If every decreasing sequence of closed sets with empty intersection
is contained, term by term, in a sequence of open sets whose closures have empty intersection,
then the space is countably paracompact. -/
theorem countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
    (h : ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → Antitone F → ⋂ n, F n = ∅ →
      ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ ⋂ n, closure (G n) = ∅) :
    CountablyParacompactSpace X := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, by simp, by simpa using hU, locallyFinite_of_finite _, by simp⟩
  obtain ⟨u, rfl⟩ := hUc.exists_eq_range hne
  have huo : ∀ n, IsOpen (u n) := fun n ↦ hUo _ (mem_range_self n)
  have hcov : ∀ x, ∃ n, x ∈ u n := fun x ↦ by
    simpa using (show x ∈ ⋃₀ range u from hU ▸ mem_univ x)
  -- the complements of the finite unions of the cover
  set F : ℕ → Set X := fun n ↦ (⋃ i ≤ n, u i)ᶜ
  have hFc : ∀ n, IsClosed (F n) := fun n ↦
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ huo i).isClosed_compl
  have hFa : Antitone F := fun m n hmn ↦
    compl_subset_compl.2 (iUnion₂_mono' fun i hi ↦ ⟨i, hi.trans hmn, subset_rfl⟩)
  have hFe : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := hcov x
    exact mem_iInter.1 hx n (mem_iUnion₂.2 ⟨n, le_rfl, hn⟩)
  obtain ⟨G, hGo, hFG, hG⟩ := h F hFc hFa hFe
  -- the refinement: `u 0`, and `u (n + 1)` cut down to the open sets `G i`, `i ≤ n`
  set W : ℕ → Set X := fun n ↦ Nat.casesOn n (u 0) fun k ↦ u (k + 1) ∩ ⋂ i ≤ k, G i
  have hWo : ∀ n, IsOpen (W n) := by
    rintro (_ | k)
    · exact huo 0
    · exact (huo _).inter ((finite_le_nat k).isOpen_biInter fun i _ ↦ hGo i)
  have hWu : ∀ n, W n ⊆ u n := by
    rintro (_ | k)
    · exact subset_rfl
    · exact inter_subset_left
  have hWf : LocallyFinite W := by
    intro x
    obtain ⟨m, hm⟩ : ∃ m, x ∉ closure (G m) := by
      by_contra! hx
      exact (eq_empty_iff_forall_notMem.1 hG) x (mem_iInter.2 hx)
    refine ⟨(closure (G m))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hm,
      (finite_le_nat m).subset fun n hn ↦ ?_⟩
    rw [mem_ofPred_eq]
    by_contra! hmn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := Nat.exists_eq_add_one.2 (by omega)
    obtain ⟨y, hyW, hy⟩ := hn
    have hyG : y ∈ ⋂ i ≤ k, G i := hyW.2
    exact hy (subset_closure (mem_iInter₂.1 hyG m (by omega)))
  refine ⟨range W, forall_mem_range.2 hWo, ?_, hWf.on_range, forall_mem_range.2 fun n ↦
    ⟨u n, mem_range_self n, hWu n⟩⟩
  refine eq_univ_of_forall fun x ↦ mem_sUnion.2 ?_
  classical
  obtain ⟨n, hxn, hmin⟩ : ∃ n, x ∈ u n ∧ ∀ j < n, x ∉ u j :=
    ⟨Nat.find (hcov x), Nat.find_spec (hcov x), fun j hj ↦ Nat.find_min (hcov x) hj⟩
  rcases n with _ | k
  · exact ⟨W 0, mem_range_self 0, hxn⟩
  · refine ⟨W (k + 1), mem_range_self (k + 1), ?_⟩
    refine ⟨hxn, mem_iInter₂.2 fun i hi ↦ hFG i ?_⟩
    refine hFa hi (mem_compl fun hx ↦ ?_)
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    exact hmin j (by omega) hxj

/-- **Ishikawa's characterisation.** A space is countably paracompact if and only if every
decreasing sequence of closed sets with empty intersection is contained, term by term, in a
sequence of open sets whose closures have empty intersection. -/
theorem countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty :
    CountablyParacompactSpace X ↔
      ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → Antitone F → ⋂ n, F n = ∅ →
        ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ ⋂ n, closure (G n) = ∅ := by
  refine ⟨fun _ F hFc hFa hF ↦ ?_, countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty⟩
  obtain ⟨G, hGo, hFG, -, hG⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc hFa hF
  exact ⟨G, hGo, hFG, hG⟩

/-- **Dowker's theorem.** A perfectly normal space is countably paracompact. Write each closed set
`F n` of a decreasing sequence with empty intersection as `⋂ k, W n k` with `W n k` open; the open
sets `H n = ⋂_{m ≤ n} W (unpair m)` contain `F n` and have empty intersection, and normality
shrinks them to open sets `G n ⊇ F n` with `closure (G n) ⊆ H n`. -/
instance (priority := 100) countablyParacompactSpace_of_perfectlyNormalSpace
    [PerfectlyNormalSpace X] : CountablyParacompactSpace X := by
  refine countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
    fun F hFc hFa hF ↦ ?_
  choose W hWo hFW using fun n ↦ (hFc n).isGδ.eq_iInter_nat
  set H : ℕ → Set X := fun n ↦ ⋂ m ≤ n, W (Nat.unpair m).1 (Nat.unpair m).2
  have hHo : ∀ n, IsOpen (H n) := fun n ↦
    (finite_le_nat n).isOpen_biInter fun m _ ↦ hWo _ _
  have hFH : ∀ n, F n ⊆ H n := fun n ↦ subset_iInter₂ fun m hm ↦
    (hFa ((Nat.unpair_left_le m).trans hm)).trans ((hFW _).subset.trans (iInter_subset _ _))
  have hHe : ⋂ n, H n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    refine (eq_empty_iff_forall_notMem.1 hF) x (mem_iInter.2 fun i ↦ ?_)
    rw [hFW i]
    refine mem_iInter.2 fun k ↦ ?_
    have := mem_iInter₂.1 (mem_iInter.1 hx (Nat.pair i k)) (Nat.pair i k) le_rfl
    rwa [Nat.unpair_pair] at this
  choose G hGo hFG hGH using fun n ↦ normal_exists_closure_subset (hFc n) (hHo n) (hFH n)
  exact ⟨G, hGo, hFG, subset_empty_iff.1 (hHe ▸ iInter_mono hGH)⟩

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.DowkerProduct
section _Consolidated_010

/-!
# Normal products and countable paracompactness

The closed-sequence criterion detects failure of normality after taking a product
with a space containing a nontrivial convergent sequence. The converse for compact
metrizable factors is developed alongside this implication.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Closed sets placed at the points of any sequence form a closed subset
of the product when their first-coordinate sets decrease to the empty set. -/
theorem isClosed_iUnion_prod_singleton_of_antitone [T1Space Y]
    {F : ℕ → Set X} (hFc : ∀ n, IsClosed (F n)) (hFa : Antitone F)
    (hF : ⋂ n, F n = ∅) (y : ℕ → Y) : IsClosed (⋃ n, F n ×ˢ {y n}) := by
  have hlf : LocallyFinite (fun n ↦ F n ×ˢ {y n}) := by
    intro x
    obtain ⟨N, hN⟩ : ∃ N, x.1 ∉ F N := by
      by_contra! h
      exact (eq_empty_iff_forall_notMem.1 hF) x.1 (mem_iInter.2 h)
    refine ⟨Prod.fst ⁻¹' (F N)ᶜ,
      ((hFc N).isOpen_compl.preimage continuous_fst).mem_nhds hN,
      (finite_le_nat N).subset fun n hn ↦ ?_⟩
    change n ≤ N
    by_contra hlt
    obtain ⟨z, hz, hzN⟩ := hn
    exact hzN (hFa (le_of_lt (lt_of_not_ge hlt)) hz.1)
  exact hlf.isClosed_iUnion fun n ↦ (hFc n).prod isClosed_singleton

/-- If a factor contains a sequence converging to a point outside its range,
normality of the product forces countable paracompactness of the other factor. -/
theorem countablyParacompactSpace_of_normalSpace_prod_of_tendsto [T1Space Y]
    [NormalSpace (X × Y)] {y : ℕ → Y} {z : Y} (hy : ∀ n, y n ≠ z)
    (hz : Tendsto y atTop (𝓝 z)) : CountablyParacompactSpace X := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hFc hFa hF
  let A : Set (X × Y) := ⋃ n, F n ×ˢ {y n}
  let B : Set (X × Y) := Prod.snd ⁻¹' {z}
  have hA : IsClosed A := isClosed_iUnion_prod_singleton_of_antitone hFc hFa hF y
  have hB : IsClosed B := isClosed_singleton.preimage continuous_snd
  have hAB : A ⊆ Bᶜ := by
    intro p hpA hpB
    obtain ⟨n, hn⟩ := mem_iUnion.1 hpA
    exact hy n ((mem_singleton_iff.1 hn.2).symm.trans hpB)
  obtain ⟨U, hUo, hAU, hUB⟩ := normal_exists_closure_subset hA hB.isOpen_compl hAB
  refine ⟨fun n ↦ (fun x : X ↦ (x, y n)) ⁻¹' U,
    fun n ↦ hUo.preimage (continuous_id.prodMk continuous_const), ?_, ?_⟩
  · intro n x hx
    exact hAU (mem_iUnion.2 ⟨n, hx, rfl⟩)
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hxy : ∀ n, (x, y n) ∈ closure U := fun n ↦
      (continuous_id.prodMk continuous_const).closure_preimage_subset U (mem_iInter.1 hx n)
    have hxz : (x, z) ∈ closure U := isClosed_closure.mem_of_tendsto
      (tendsto_const_nhds.prodMk_nhds hz) (Eventually.of_forall hxy)
    exact hUB hxz rfl

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.DowkerInterval
section _Consolidated_011

/-!
# The unit interval detects failure of countable paracompactness

A space whose product with the unit interval is normal is countably paracompact.
The reciprocals of positive integers give the required convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

private def intervalSequence (n : ℕ) : unitInterval :=
  ⟨1 / ((n : ℝ) + 1), by
    constructor
    · positivity
    · apply (div_le_one (by positivity : (0 : ℝ) < (n : ℝ) + 1)).2
      exact le_add_of_nonneg_left (Nat.cast_nonneg n)⟩

private theorem intervalSequence_ne_zero (n : ℕ) : intervalSequence n ≠ 0 := by
  intro h
  have hh := congrArg Subtype.val h
  have hp : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  exact hp.ne' hh

private theorem tendsto_intervalSequence : Tendsto intervalSequence atTop (𝓝 0) := by
  apply tendsto_subtype_rng.2
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- Normality of the product with the unit interval forces countable paracompactness. -/
theorem countablyParacompactSpace_of_normalSpace_prod_unitInterval
    {X : Type*} [TopologicalSpace X] [NormalSpace (X × unitInterval)] :
    CountablyParacompactSpace X :=
  countablyParacompactSpace_of_normalSpace_prod_of_tendsto
    intervalSequence_ne_zero tendsto_intervalSequence

/-- A space that is not countably paracompact has nonnormal product with the unit interval. -/
theorem not_normalSpace_prod_unitInterval_of_not_countablyParacompactSpace
    {X : Type*} [TopologicalSpace X] (h : ¬CountablyParacompactSpace X) :
    ¬NormalSpace (X × unitInterval) := fun _ ↦
  h countablyParacompactSpace_of_normalSpace_prod_unitInterval

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.DowkerCompactProduct
section _Consolidated_012

/-!
# Normal products with compact second-countable spaces

Finite unions of a countable basis separate the two closed fibres. Countable
paracompactness supplies a locally finite refinement on the first factor, and
Mathlib's shrinking lemma supplies an open shrinking. Products of those shrunken
sets with the selected fibre neighbourhoods give a separation in the product.

The argument follows Willard, *General Topology*, Theorem 21.4, using a single
chosen finite basis union for each refinement member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable family of fibre neighbourhoods separates closed subsets of a
product when the first factor is normal and countably paracompact, and the second
factor is compact. The closure condition on the fibre neighbourhood is essential. -/
theorem exists_open_closure_subset_prod_of_countable_fibres
    [NormalSpace X] [CountablyParacompactSpace X] [CompactSpace Y]
    {A B : Set (X × Y)} (hA : IsClosed A) (hB : IsClosed B)
    {ι : Type*} [Countable ι] (H : ι → Set Y) (hHo : ∀ i, IsOpen (H i))
    (hcover : ∀ x : X, ∃ i, (∀ y, (x, y) ∈ A → y ∈ H i) ∧
      (∀ y, (x, y) ∈ B → y ∉ closure (H i))) :
    ∃ W : Set (X × Y), IsOpen W ∧ A ⊆ W ∧ closure W ⊆ Bᶜ := by
  classical
  let U : ι → Set X := fun i ↦
    (Prod.fst '' (A ∩ (univ ×ˢ (H i)ᶜ)))ᶜ ∩
      (Prod.fst '' (B ∩ (univ ×ˢ closure (H i))))ᶜ
  have hUo : ∀ i, IsOpen (U i) := fun i ↦
    (isClosedMap_fst_of_compactSpace _
      (hA.inter (isClosed_univ.prod (hHo i).isClosed_compl))).isOpen_compl.inter
    (isClosedMap_fst_of_compactSpace _
      (hB.inter (isClosed_univ.prod isClosed_closure))).isOpen_compl
  have hUcover : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hiA, hiB⟩ := hcover x
    refine mem_sUnion.2 ⟨U i, mem_range_self i, ?_, ?_⟩
    · rintro ⟨⟨a, b⟩, ⟨hab, -, hb⟩, hax⟩
      dsimp at hax
      subst a
      exact hb (hiA b hab)
    · rintro ⟨⟨a, b⟩, ⟨hab, -, hb⟩, hax⟩
      dsimp at hax
      subst a
      exact hiB b hab hb
  obtain ⟨V, hVo, hVcover, hVlf, hVU⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement (range U) (countable_range U)
      (forall_mem_range.2 hUo) hUcover
  have hselect : ∀ v : V, ∃ i, (v : Set X) ⊆ U i := by
    intro v
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hVU v v.property
    exact ⟨i, hi⟩
  choose index hindex using hselect
  have hVcov : ⋃ v : V, (v : Set X) = univ := by
    simpa only [sUnion_eq_iUnion] using hVcover
  obtain ⟨w, hwcover, hwo, hwc⟩ := exists_iUnion_eq_closure_subset
    (fun v : V ↦ hVo v v.property) hVlf.point_finite hVcov
  have hwlf : LocallyFinite w := hVlf.subset fun v ↦ subset_closure.trans (hwc v)
  let W : Set (X × Y) := ⋃ v : V, w v ×ˢ H (index v)
  refine ⟨W, isOpen_iUnion fun v ↦ (hwo v).prod (hHo (index v)), ?_, ?_⟩
  · intro p hp
    obtain ⟨v, hv⟩ := mem_iUnion.1 (hwcover.symm ▸ mem_univ p.1)
    have hxU := hindex v (hwc v (subset_closure hv))
    have hyH : p.2 ∈ H (index v) := by
      by_contra hy
      exact hxU.1 ⟨p, ⟨hp, mem_univ _, hy⟩, rfl⟩
    exact mem_iUnion.2 ⟨v, hv, hyH⟩
  · intro p hp hpB
    rw [show W = ⋃ v : V, w v ×ˢ H (index v) from rfl,
      (hwlf.prod_right (fun v ↦ H (index v))).closure_iUnion] at hp
    obtain ⟨v, hv⟩ := mem_iUnion.1 hp
    rw [closure_prod_eq] at hv
    have hxU := hindex v (hwc v hv.1)
    exact hxU.2 ⟨p, ⟨hpB, mem_univ _, hv.2⟩, rfl⟩

/-- Finite unions from a countable basis separate any two disjoint closed fibres
in a compact regular second-countable space. -/
theorem exists_finite_basis_fibre_separator [CompactSpace Y] [RegularSpace Y]
    [SecondCountableTopology Y] {A B : Set (X × Y)} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) (x : X) :
    ∃ s : Finset (countableBasis Y),
      (∀ y, (x, y) ∈ A → y ∈ ⋃ b ∈ s, (b : Set Y)) ∧
      (∀ y, (x, y) ∈ B → y ∉ closure (⋃ b ∈ s, (b : Set Y))) := by
  classical
  let C : Set Y := (fun y : Y ↦ (x, y)) ⁻¹' A
  let D : Set Y := (fun y : Y ↦ (x, y)) ⁻¹' B
  have hC : IsClosed C := hA.preimage (continuous_const.prodMk continuous_id)
  have hD : IsClosed D := hB.preimage (continuous_const.prodMk continuous_id)
  have hbasis : ∀ y : C, ∃ b : countableBasis Y,
      (y : Y) ∈ (b : Set Y) ∧ closure (b : Set Y) ⊆ Dᶜ := by
    intro y
    have hyD : (y : Y) ∉ D := fun h ↦ disjoint_left.1 hAB y.property h
    obtain ⟨b, hb, hyb, hbc⟩ := (isBasis_countableBasis Y).exists_closure_subset
      (hD.isOpen_compl.mem_nhds hyD)
    exact ⟨⟨b, hb⟩, hyb, hbc⟩
  choose b hyb hbc using hbasis
  obtain ⟨t, ht⟩ := hC.isCompact.elim_finite_subcover (fun y : C ↦ (b y : Set Y))
    (fun y ↦ isOpen_of_mem_countableBasis (b y).property)
    (fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hyb ⟨y, hy⟩⟩)
  refine ⟨t.image b, ?_, ?_⟩
  · intro y hy
    obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 (ht hy)
    exact mem_iUnion₂.2 ⟨b a, Finset.mem_image.2 ⟨a, ha, rfl⟩, hya⟩
  · intro y hy hycl
    rw [Finset.closure_biUnion] at hycl
    obtain ⟨v, hv, hyv⟩ := mem_iUnion₂.1 hycl
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 hv
    exact hbc a hyv hy

/-- The product of a normal countably paracompact space with a compact regular
second-countable space is normal. In particular this applies to compact metric spaces. -/
theorem normalSpace_prod_of_countablyParacompactSpace [NormalSpace X]
    [CountablyParacompactSpace X] [CompactSpace Y] [RegularSpace Y]
    [SecondCountableTopology Y] : NormalSpace (X × Y) := by
  classical
  constructor
  intro A B hA hB hAB
  obtain ⟨W, hWo, hAW, hWB⟩ := exists_open_closure_subset_prod_of_countable_fibres hA hB
    (fun s : Finset (countableBasis Y) ↦ ⋃ b ∈ s, (b : Set Y))
    (fun s ↦ isOpen_biUnion fun b _ ↦ isOpen_of_mem_countableBasis b.property)
    (exists_finite_basis_fibre_separator hA hB hAB)
  refine ⟨W, (closure W)ᶜ, hWo, isClosed_closure.isOpen_compl, hAW, ?_, ?_⟩
  · intro p hp hpW
    exact hWB hpW hp
  · exact disjoint_compl_right.mono_left subset_closure

/-- **Dowker's characterization.** For a normal space, countable paracompactness
is equivalent to normality of its product with the unit interval. -/
theorem countablyParacompactSpace_iff_normalSpace_prod_unitInterval
    [NormalSpace X] : CountablyParacompactSpace X ↔ NormalSpace (X × unitInterval) := by
  constructor
  · intro h
    let := h
    exact normalSpace_prod_of_countablyParacompactSpace
  · intro h
    let := h
    exact countablyParacompactSpace_of_normalSpace_prod_unitInterval

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.FullNormalCountableParacompact
section _Consolidated_013

/-!
# Point-star refinements imply countable paracompactness

Apply a point-star refinement to the complements of a decreasing closed
sequence. The unions of refinement members meeting each closed set are open
envelopes with empty intersection. Normality then shrinks these envelopes, so
the closed-sequence criterion applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Every fully T₄ space is countably paracompact. -/
theorem FullyT4Space.countablyParacompactSpace {X : Type*} [TopologicalSpace X]
    [FullyT4Space X] : CountablyParacompactSpace X := by
  classical
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hFc _ hF
  have hcov : ⋃₀ range (fun n ↦ (F n)ᶜ) = univ := by
    ext x
    simp only [sUnion_range, mem_iUnion, mem_compl_iff, mem_univ, iff_true]
    by_contra! h
    have hx := mem_iInter.2 h
    simp only [hF, mem_empty_iff_false] at hx
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement
    (range (fun n ↦ (F n)ᶜ)) (by rintro _ ⟨n, rfl⟩; exact (hFc n).isOpen_compl) hcov
  let U : ℕ → Set X := fun n ↦ ⋃₀ {v ∈ V | (v ∩ F n).Nonempty}
  have hUo (n : ℕ) : IsOpen (U n) := isOpen_sUnion fun v hv ↦ hVo v hv.1
  have hFU (n : ℕ) : F n ⊆ U n := by
    intro x hx
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hV ▸ mem_univ x)
    exact mem_sUnion.2 ⟨v, ⟨hv, x, hxv, hx⟩, hxv⟩
  have hUi : ⋂ n, U n = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hstar x
    obtain ⟨v, ⟨hv, y, hyv, hyF⟩, hxv⟩ := mem_sUnion.1 (mem_iInter.1 hx n)
    exact hsub v hv hxv hyv hyF
  choose G hGo hFG hGU using fun n ↦ normal_exists_closure_subset (hFc n) (hUo n) (hFU n)
  exact ⟨G, hGo, hFG, subset_empty_iff.1 (hUi ▸ iInter_mono hGU)⟩

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.FullNormalSeparable
section _Consolidated_014

/-!
# Separable spaces with point-star refinements are Lindelöf

A countable dense set meets every nonempty member of an open refinement.
The point-star condition assigns an original cover member to each of those
dense points; these countably many original members cover the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A separable fully T4 space is Lindelöf, without additional separation assumptions. -/
theorem lindelofSpace_of_separableSpace_of_fullyT4Space {X : Type*}
    [TopologicalSpace X] [SeparableSpace X] [FullyT4Space X] : LindelofSpace X := by
  classical
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  refine ⟨isLindelof_of_countable_subcover fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (forall_mem_range.2 hUo) (by rw [sUnion_range]; exact univ_subset_iff.1 hU)
  have hchoice : ∀ x, ∃ i, ∀ v ∈ V, x ∈ v → v ⊆ U i := by
    intro x
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hstar x
    exact ⟨i, hi⟩
  choose i hi using hchoice
  refine ⟨i '' D, hDc.image i, ?_⟩
  intro x _
  obtain ⟨v, hv, hx⟩ := mem_sUnion.1 (hV.symm ▸ mem_univ x)
  obtain ⟨d, hdv, hdD⟩ := hDd.inter_open_nonempty v (hVo v hv) ⟨x, hx⟩
  exact mem_iUnion₂.2 ⟨i d, mem_image_of_mem i hdD, hi d v hv hdv hx⟩

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.KappaDowker
section _Consolidated_015

/-!
# Morita's conjecture M(a): the Atsuji–Rudin theorem

Problem TBE-OP-0019 asks whether a normal `T₁` space `X` must be discrete when `X × Y` is normal
for every normal `T₁` space `Y`. The answer is yes, by a theorem of Atsuji and Rudin.

Atsuji showed that if `X` has a non-isolated point `p`, and `κ` is the least cardinality of a set
accumulating at `p` and not containing it, then `X × Y` is not normal for any space `Y` carrying a
κ-Dowker family: a decreasing family `(D_α)_{α < κ}` of closed sets with empty intersection that
admits no open expansion with empty intersection. Rudin constructed, for every infinite cardinal
`κ`, a normal Hausdorff space with such a family. Here Rudin's space lives in `Type 1`; it is
small, so it is transported to `Type`.

## Main results

* `TopologyByExample.KappaDowker.exists_kappaDowker`: for every infinite `κ : Cardinal.{0}`
  there is a normal `T₁` space in `Type` with a κ-Dowker family.

## References and sources

* K. Morita, "Some problems on normality of products of spaces", Fourth Prague Topological
  Symposium, 1976, Part B (1977), 296–297 (the question).
* M. Atsuji, "On normality of the product of two spaces", ibid., 25–27 (the reduction).
* M. E. Rudin, "κ-Dowker spaces", Czechoslovak Math. J. 28 (1978), 324–326 (the spaces).

These three were read directly. Rudin's construction generalises her 1971 Dowker space
(Fund. Math. 73), which was not read directly: it was followed through the library's
formalization in `TopologyByExample.Spaces.RudinPart01` and `TopologyByExample.Spaces.RudinPart02`
and a summary. Accordingly, `TbeOp0019.Basic` and `TbeOp0019.Normal` are adapted from those
files, and `Cardinals`, `Limit`, `Closed` and `Cone` generalise their lemmas. Chiba,
Przymusiński and Rudin's 1986 paper on Morita's conjectures was not consulted.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.KappaDowker

/-- **Rudin.** For every infinite cardinal `κ` there is a normal `T₁` space in `Type` with a
κ-Dowker family indexed by the initial ordinal of `κ`. -/
theorem exists_kappaDowker (κ : Cardinal.{0}) (hκ : ℵ₀ ≤ κ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (D : κ.ord.ToType → Set Y),
      NormalSpace Y ∧ T1Space Y ∧ IsKappaDowkerFamily D := by
  obtain ⟨P⟩ := Params.nonempty κ hκ
  exact exists_small_of_small.{0} (isKappaDowkerFamily_D P)

/-- **Atsuji–Rudin.** A `T₁` space whose product with every normal `T₁` space is normal is
discrete. -/
theorem discrete_of_normal_products (X : Type) [TopologicalSpace X] [T1Space X]
    (hprod : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y → NormalSpace (X × Y)) :
    DiscreteTopology X := by
  refine discreteTopology_of_forall_normal_prod.{0, 0} fun κ hκ ↦ ?_
  obtain ⟨Y, _, D, hN, hT, hD⟩ := exists_kappaDowker κ hκ
  exact ⟨Y, inferInstance, D, hD, hprod Y hN hT⟩

end TopologyByExample.KappaDowker

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.KnasterDowkerBouquet
section _Consolidated_016

/-!
# The Knaster–Kuratowski bouquet over a topological space

Given a topological space `D`, `KnasterDowkerBouquet D` attaches a copy of the Knaster–Kuratowski
fan `K` to each point `d : D` by identifying the basepoint `kBase ∈ K` of the `d`-th fan with `d`
and collapsing all copies of the apex `kApex ∈ K` to a single global apex `apex`.

A subset `U` of `KnasterDowkerBouquet D` is open if and only if:
1. whenever `apex ∈ U`, there exists `r > 0` such that `petal d z ∈ U` for all `d : D` and all
   `z : KInner` with `dist z.val kApex < r`;
2. whenever `base d ∈ U`, there exist an open neighbourhood `V` of `d` in `D` and `ε > 0` such that
   `base x ∈ U` for all `x ∈ V` and `petal x z ∈ U` for all `x ∈ V` and `z : KInner` with
   `dist z.val kBase < ε`;
3. for every `d : D`, `{z : KInner | petal d z ∈ U}` is open in `KInner`.

## Main definitions

* `TopologyByExample.KnasterDowkerBouquet`: the bouquet over `D`, with constructors `apex`, `base`,
  and `petal`.
* `TopologyByExample.KnasterDowkerBouquet.apexBall`,
  `TopologyByExample.KnasterDowkerBouquet.baseNbhd`,
  `TopologyByExample.KnasterDowkerBouquet.strip`: canonical open sets.

## Main results

* `TopologyByExample.KnasterDowkerBouquet.isClosedEmbedding_base`: `D` embeds as a closed subspace.
* `TopologyByExample.KnasterDowkerBouquet.isOpenEmbedding_petal`: each open petal `KInner` embeds
  openly.
* `TopologyByExample.KnasterDowkerBouquet.hasDispersionPoint`: when `D` is totally disconnected,
  `apex` is a dispersion point.
* `TopologyByExample.KnasterDowkerBouquet.not_stronglyConnectedSpace`,
  `TopologyByExample.KnasterDowkerBouquet.not_locallyConnectedSpace`: when `D` is nonempty, the
  bouquet is neither strongly connected nor locally connected.
* Separation preservation (`T2Space`, `T25Space`, `RegularSpace`, `FunctionallyHausdorffSpace`,
  `CompletelyRegularSpace`, `NormalSpace`, `CompletelyNormalSpace`) and covering preservation
  (`CountablyMetacompactSpace`).
* Closed-subspace reflection of separation and countable-metacompactness failures from `D`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

namespace KnasterDowkerBouquet

/-- Abbreviation for the Knaster–Kuratowski fan `K`. -/
abbrev K : Type := KnasterKuratowskiFan

/-- The apex point of `K`. -/
def kApex : K := KnasterKuratowski.apexPt

/-- A fixed non-apex basepoint of `K`, at the foot of the segment over `someEndpoint`. -/
def kBase : K := KnasterKuratowski.toFan KnasterKuratowski.baseParam

/-- The basepoint `kBase` is distinct from `kApex`. -/
theorem kBase_ne_kApex : kBase ≠ kApex := by
  have h : kBase ∈ range KnasterKuratowski.toFan := ⟨KnasterKuratowski.baseParam, rfl⟩
  rw [KnasterKuratowski.range_toFan] at h
  exact h

/-- The positive metric distance between `kBase` and `kApex`. -/
def d0 : ℝ := dist kBase kApex

/-- `d0` is strictly positive. -/
theorem d0_pos : 0 < d0 := dist_pos.2 kBase_ne_kApex

/-- The doubly punctured Knaster–Kuratowski fan `K \ {kApex, kBase}`. -/
abbrev KInner : Type := { z : K // z ≠ kApex ∧ z ≠ kBase }

/-- Every point of `KInner` has strictly positive distance from `kApex`. -/
theorem dist_kApex_pos (z : KInner) : 0 < dist z.val kApex := dist_pos.2 z.property.1

/-- Every point of `KInner` has strictly positive distance from `kBase`. -/
theorem dist_kBase_pos (z : KInner) : 0 < dist z.val kBase := dist_pos.2 z.property.2

/-- A witness parameter distinct from `baseParam`, at height `1 / 4` over `someEndpoint`. -/
def witnessParam : KnasterKuratowski.params :=
  ⟨(KnasterKuratowski.someEndpoint, 1 / 4), KnasterKuratowski.someEndpoint_mem.1,
    ⟨by norm_num, by norm_num⟩,
    iff_of_true KnasterKuratowski.someEndpoint_mem ⟨1 / 4, by norm_num⟩⟩

/-- `witnessParam` is distinct from `baseParam`. -/
theorem witnessParam_ne_baseParam : witnessParam ≠ KnasterKuratowski.baseParam := by
  intro h
  have h2 := congrArg (fun q : KnasterKuratowski.params ↦ q.val.2) h
  norm_num [witnessParam, KnasterKuratowski.baseParam] at h2

/-- A concrete point of `KInner`. -/
def witnessInner : KInner :=
  ⟨KnasterKuratowski.toFan witnessParam, by
    refine ⟨?_, ?_⟩
    · have h : KnasterKuratowski.toFan witnessParam ∈ range KnasterKuratowski.toFan :=
        ⟨witnessParam, rfl⟩
      rw [KnasterKuratowski.range_toFan] at h
      exact h
    · intro h
      exact witnessParam_ne_baseParam (KnasterKuratowski.isEmbedding_toFan.injective h)⟩

/-- `KInner` is totally disconnected, being a subspace of `{kApex}ᶜ`. -/
instance instTotallyDisconnectedSpaceKInner : TotallyDisconnectedSpace KInner := by
  have : TotallyDisconnectedSpace ({kApex}ᶜ : Set K) :=
    KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
  refine totallyDisconnectedSpace_of_injective
    (f := fun z : KInner ↦ (⟨z.val, z.property.1⟩ : ({kApex}ᶜ : Set K)))
    (continuous_subtypeVal.subtype_mk _) ?_
  intro z₁ z₂ h
  exact Subtype.ext (congrArg (fun x : ({kApex}ᶜ : Set K) ↦ x.val) h)

/-- `KInner` is not discrete, since `witnessInner` is not isolated. -/
theorem not_discreteTopology_kInner : ¬DiscreteTopology KInner := by
  intro _
  have hopen_inner : IsOpen ({witnessInner} : Set KInner) := isOpen_discrete _
  have hopen_K : IsOpen ({z : K | z ≠ kApex ∧ z ≠ kBase}) :=
    (isClosed_singleton.isOpen_compl).inter (isClosed_singleton.isOpen_compl)
  have hopen_val : IsOpen ({KnasterKuratowski.toFan witnessParam} : Set K) := by
    have heq : ((↑) : KInner → K) '' ({witnessInner} : Set KInner) =
        {KnasterKuratowski.toFan witnessParam} := by
      ext z
      simp [witnessInner]
    rw [← heq]
    exact hopen_K.isOpenEmbedding_subtypeVal.isOpenMap _ hopen_inner
  have hopen_param : IsOpen ({witnessParam} : Set KnasterKuratowski.params) := by
    have hpre : KnasterKuratowski.toFan ⁻¹' ({KnasterKuratowski.toFan witnessParam} : Set K) =
        {witnessParam} := by
      ext q
      simp [KnasterKuratowski.isEmbedding_toFan.injective.eq_iff]
    rw [← hpre]
    exact hopen_val.preimage KnasterKuratowski.continuous_toFan
  exact KnasterKuratowski.not_isOpen_singleton_params witnessParam hopen_param

end KnasterDowkerBouquet

/-- The Knaster–Kuratowski bouquet over a space `D`: one global apex, a copy of `D` as basepoints,
and an open petal `K \ {kApex, kBase}` attached to each `d : D`. -/
inductive KnasterDowkerBouquet (D : Type u) : Type u
  /-- The global dispersion apex shared by all petals. -/
  | apex : KnasterDowkerBouquet D
  /-- The copy of the base space `D`. -/
  | base : D → KnasterDowkerBouquet D
  /-- The open petal over `d : D`. -/
  | petal : D → KnasterDowkerBouquet.KInner → KnasterDowkerBouquet D

namespace KnasterDowkerBouquet

variable {D : Type u}

/-- `KnasterDowkerBouquet D` is always nonempty, containing `apex`. -/
instance instNonempty : Nonempty (KnasterDowkerBouquet D) := ⟨apex⟩

/-- `KnasterDowkerBouquet D` is nontrivial whenever `D` is nonempty. -/
instance instNontrivial [Nonempty D] : Nontrivial (KnasterDowkerBouquet D) :=
  ⟨⟨apex, base (Classical.arbitrary D), by intro h; cases h⟩⟩

/-- `KnasterDowkerBouquet D` is not a subsingleton whenever `D` is nonempty. -/
theorem not_subsingleton [Nonempty D] : ¬Subsingleton (KnasterDowkerBouquet D) :=
  not_subsingleton_iff_nontrivial.2 inferInstance

/-- `base` is injective. -/
theorem base_injective : Function.Injective (base : D → KnasterDowkerBouquet D) := by
  intro d₁ d₂ h
  injection h

/-- `petal d` is injective. -/
theorem petal_injective (d : D) :
    Function.Injective (petal d : KInner → KnasterDowkerBouquet D) := by
  intro z₁ z₂ h
  injection h

/-! ### Canonical sets (purely set-theoretic) -/

/-- The open ball of radius `r` around `apex`. -/
def apexBall (r : ℝ) : Set (KnasterDowkerBouquet D) :=
  { x | match x with
    | apex => True
    | base _ => False
    | petal _ z => dist z.val kApex < r }

/-- The closed ball of radius `r` around `apex`. -/
def closedApexBall (r : ℝ) : Set (KnasterDowkerBouquet D) :=
  { x | match x with
    | apex => True
    | base _ => False
    | petal _ z => dist z.val kApex ≤ r }

/-- The basic open collar around `base '' V` of radius `ε`. -/
def baseNbhd (V : Set D) (ε : ℝ) : Set (KnasterDowkerBouquet D) :=
  { x | match x with
    | apex => False
    | base d => d ∈ V
    | petal d z => d ∈ V ∧ dist z.val kBase < ε }

/-- The closed collar around `base '' F` of radius `ε`. -/
def closedBaseNbhd (F : Set D) (ε : ℝ) : Set (KnasterDowkerBouquet D) :=
  { x | match x with
    | apex => False
    | base d => d ∈ F
    | petal d z => d ∈ F ∧ dist z.val kBase ≤ ε }

/-- The full strip over a subset `V ⊆ D`, containing `base d` and all `petal d z` for `d ∈ V`. -/
def strip (V : Set D) : Set (KnasterDowkerBouquet D) :=
  { x | match x with
    | apex => False
    | base d => d ∈ V
    | petal d _ => d ∈ V }

@[simp] theorem mem_apexBall_apex (r : ℝ) : (apex : KnasterDowkerBouquet D) ∈ apexBall r := trivial
@[simp] theorem not_mem_apexBall_base (r : ℝ) (d : D) : base d ∉ apexBall r := id
@[simp] theorem mem_apexBall_petal (r : ℝ) (d : D) (z : KInner) :
    petal d z ∈ apexBall r ↔ dist z.val kApex < r := Iff.rfl

@[simp] theorem mem_closedApexBall_apex (r : ℝ) :
    (apex : KnasterDowkerBouquet D) ∈ closedApexBall r := trivial
@[simp] theorem not_mem_closedApexBall_base (r : ℝ) (d : D) : base d ∉ closedApexBall r := id
@[simp] theorem mem_closedApexBall_petal (r : ℝ) (d : D) (z : KInner) :
    petal d z ∈ closedApexBall r ↔ dist z.val kApex ≤ r := Iff.rfl

@[simp] theorem not_mem_baseNbhd_apex (V : Set D) (ε : ℝ) :
    (apex : KnasterDowkerBouquet D) ∉ baseNbhd V ε := id
@[simp] theorem mem_baseNbhd_base (V : Set D) (ε : ℝ) (d : D) :
    base d ∈ baseNbhd V ε ↔ d ∈ V := Iff.rfl
@[simp] theorem mem_baseNbhd_petal (V : Set D) (ε : ℝ) (d : D) (z : KInner) :
    petal d z ∈ baseNbhd V ε ↔ d ∈ V ∧ dist z.val kBase < ε := Iff.rfl

@[simp] theorem not_mem_closedBaseNbhd_apex (F : Set D) (ε : ℝ) :
    (apex : KnasterDowkerBouquet D) ∉ closedBaseNbhd F ε := id
@[simp] theorem mem_closedBaseNbhd_base (F : Set D) (ε : ℝ) (d : D) :
    base d ∈ closedBaseNbhd F ε ↔ d ∈ F := Iff.rfl
@[simp] theorem mem_closedBaseNbhd_petal (F : Set D) (ε : ℝ) (d : D) (z : KInner) :
    petal d z ∈ closedBaseNbhd F ε ↔ d ∈ F ∧ dist z.val kBase ≤ ε := Iff.rfl

@[simp] theorem not_mem_strip_apex (V : Set D) :
    (apex : KnasterDowkerBouquet D) ∉ strip V := id
@[simp] theorem mem_strip_base (V : Set D) (d : D) : base d ∈ strip V ↔ d ∈ V := Iff.rfl
@[simp] theorem mem_strip_petal (V : Set D) (d : D) (z : KInner) :
    petal d z ∈ strip V ↔ d ∈ V := Iff.rfl

/-- The canonical inclusion of the Knaster–Kuratowski fan `K` into the `d`-th petal. -/
def iota (d : D) (z : K) : KnasterDowkerBouquet D :=
  if h1 : z = kApex then apex
  else if h2 : z = kBase then base d
  else petal d ⟨z, h1, h2⟩

/-- `iota d` sends `kApex` to `apex`. -/
theorem iota_kApex (d : D) : iota d kApex = apex := by simp [iota]

/-- `iota d` sends `kBase` to `base d`. -/
theorem iota_kBase (d : D) : iota d kBase = base d := by simp [iota, kBase_ne_kApex]

/-- `iota d` agrees with `petal d` on `KInner`. -/
theorem iota_of_inner (d : D) (z : KInner) : iota d z.val = petal d z := by
  simp [iota, z.property.1, z.property.2]

/-- A continuous `[0, 1]`-valued bump function equal to `0` at `apex` and `1` on `base` and outside
`apexBall r`. -/
def apexBump (r : ℝ) : KnasterDowkerBouquet D → ℝ
  | apex => 0
  | base _ => 1
  | petal _ z => min 1 (dist z.val kApex / r)

/-- `apexBump r` takes values in `[0, 1]` whenever `0 < r`. -/
theorem apexBump_mem_unitInterval {r : ℝ} (hr0 : 0 < r) (x : KnasterDowkerBouquet D) :
    apexBump r x ∈ unitInterval := by
  cases x with
  | apex => exact ⟨le_rfl, zero_le_one⟩
  | base _ => exact ⟨zero_le_one, le_rfl⟩
  | petal _ z =>
    exact ⟨le_min zero_le_one (div_nonneg dist_nonneg hr0.le), min_le_left _ _⟩

/-- A continuous `[0, 1]`-valued bump function equal to `0` at `petal d z` and `1` outside
`petal d '' Metric.ball z δ`. -/
def petalBump (d : D) (z : KInner) (δ : ℝ) : KnasterDowkerBouquet D → ℝ
  | apex => 1
  | base _ => 1
  | petal d' w => by classical exact if d' = d then min 1 (dist w z / δ) else 1

/-- `petalBump d z δ` takes values in `[0, 1]` whenever `0 < δ`. -/
theorem petalBump_mem_unitInterval (d : D) (z : KInner) {δ : ℝ} (hδ0 : 0 < δ)
    (x : KnasterDowkerBouquet D) : petalBump d z δ x ∈ unitInterval := by
  cases x with
  | apex => exact ⟨zero_le_one, le_rfl⟩
  | base _ => exact ⟨zero_le_one, le_rfl⟩
  | petal d' w =>
    classical
    change (if d' = d then min 1 (dist w z / δ) else 1) ∈ unitInterval
    split_ifs
    · exact ⟨le_min zero_le_one (div_nonneg dist_nonneg hδ0.le), min_le_left _ _⟩
    · exact ⟨zero_le_one, le_rfl⟩

/-! ### Topology on `KnasterDowkerBouquet D` -/

variable [TopologicalSpace D]

/-- The open-set predicate defining the topology on `KnasterDowkerBouquet D`. -/
def IsOpenSet (U : Set (KnasterDowkerBouquet D)) : Prop :=
  (apex ∈ U → ∃ r : ℝ, 0 < r ∧ ∀ (d : D) (z : KInner), dist z.val kApex < r → petal d z ∈ U) ∧
  (∀ d : D, base d ∈ U →
    ∃ V : Set D, IsOpen V ∧ d ∈ V ∧
      ∃ ε : ℝ, 0 < ε ∧ (∀ x ∈ V, base x ∈ U) ∧
        (∀ x ∈ V, ∀ z : KInner, dist z.val kBase < ε → petal x z ∈ U)) ∧
  (∀ d : D, IsOpen (petal d ⁻¹' U))

instance instTopologicalSpace : TopologicalSpace (KnasterDowkerBouquet D) where
  IsOpen := IsOpenSet
  isOpen_univ :=
    ⟨fun _ ↦ ⟨1, one_pos, fun _ _ _ ↦ trivial⟩,
     fun _ _ ↦ ⟨univ, isOpen_univ, trivial, 1, one_pos, fun _ _ ↦ trivial, fun _ _ _ _ ↦ trivial⟩,
     fun _ ↦ isOpen_univ⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun hapex ↦ ?_, fun d hbase ↦ ?_, fun d ↦ (h₁.2.2 d).inter (h₂.2.2 d)⟩
    · obtain ⟨r₁, hr₁, hU₁⟩ := h₁.1 hapex.1
      obtain ⟨r₂, hr₂, hU₂⟩ := h₂.1 hapex.2
      exact ⟨min r₁ r₂, lt_min hr₁ hr₂, fun d z hz ↦
        ⟨hU₁ d z (lt_of_lt_of_le hz (min_le_left _ _)),
         hU₂ d z (lt_of_lt_of_le hz (min_le_right _ _))⟩⟩
    · obtain ⟨V₁, hV₁, hd₁, ε₁, hε₁, hb₁, hp₁⟩ := h₁.2.1 d hbase.1
      obtain ⟨V₂, hV₂, hd₂, ε₂, hε₂, hb₂, hp₂⟩ := h₂.2.1 d hbase.2
      exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hd₁, hd₂⟩, min ε₁ ε₂, lt_min hε₁ hε₂,
        fun x hx ↦ ⟨hb₁ x hx.1, hb₂ x hx.2⟩,
        fun x hx z hz ↦ ⟨hp₁ x hx.1 z (lt_of_lt_of_le hz (min_le_left _ _)),
          hp₂ x hx.2 z (lt_of_lt_of_le hz (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun hapex ↦ ?_, fun d hbase ↦ ?_, fun d ↦ ?_⟩
    · obtain ⟨U, hU, haU⟩ := mem_sUnion.1 hapex
      obtain ⟨r, hr, hUr⟩ := (hS U hU).1 haU
      exact ⟨r, hr, fun d z hz ↦ mem_sUnion.2 ⟨U, hU, hUr d z hz⟩⟩
    · obtain ⟨U, hU, hdU⟩ := mem_sUnion.1 hbase
      obtain ⟨V, hV, hdV, ε, hε, hb, hp⟩ := (hS U hU).2.1 d hdU
      exact ⟨V, hV, hdV, ε, hε,
        fun x hx ↦ mem_sUnion.2 ⟨U, hU, hb x hx⟩,
        fun x hx z hz ↦ mem_sUnion.2 ⟨U, hU, hp x hx z hz⟩⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.2 d

/-- Characterization of open sets in `KnasterDowkerBouquet D`. -/
theorem isOpen_iff {U : Set (KnasterDowkerBouquet D)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

/-- `base : D → KnasterDowkerBouquet D` is continuous. -/
theorem continuous_base : Continuous (base : D → KnasterDowkerBouquet D) := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  intro d hd
  obtain ⟨V, hV, hdV, _, _, hb, _⟩ := hU.2.1 d hd
  exact ⟨V, fun x hx ↦ hb x hx, hV, hdV⟩

/-- `petal d : KInner → KnasterDowkerBouquet D` is continuous. -/
theorem continuous_petal (d : D) : Continuous (petal d : KInner → KnasterDowkerBouquet D) :=
  continuous_def.2 fun _ hU ↦ hU.2.2 d

/-! ### Openness and closedness of canonical sets -/

/-- `apexBall r` is open whenever `0 < r`. -/
theorem isOpen_apexBall {r : ℝ} (hr : 0 < r) :
    IsOpen (apexBall r : Set (KnasterDowkerBouquet D)) := by
  refine ⟨fun _ ↦ ⟨r, hr, fun _ _ hz ↦ hz⟩, fun _ h ↦ h.elim, fun _ ↦ ?_⟩
  exact isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const

/-- `closedApexBall r` is closed whenever `r < d0`. -/
theorem isClosed_closedApexBall {r : ℝ} (hr : r < d0) :
    IsClosed (closedApexBall r : Set (KnasterDowkerBouquet D)) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun h ↦ (h trivial).elim, fun d _ ↦ ?_, fun d ↦ ?_⟩
  · refine ⟨univ, isOpen_univ, trivial, d0 - r, sub_pos.2 hr, fun _ _ h ↦ h,
      fun _ _ z hz hle ↦ ?_⟩
    have hle' : dist z.val kApex ≤ r := hle
    have htri : d0 ≤ dist z.val kBase + dist z.val kApex := by
      simpa [d0, dist_comm] using dist_triangle kBase z.val kApex
    linarith
  · have hpre : petal d ⁻¹' (closedApexBall r)ᶜ = { z : KInner | r < dist z.val kApex } := by
      ext z
      simp [closedApexBall]
    rw [hpre]
    exact isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)

/-- `closure (apexBall r) ⊆ closedApexBall r` whenever `r < d0`. -/
theorem closure_apexBall_subset {r : ℝ} (hr : r < d0) :
    closure (apexBall r : Set (KnasterDowkerBouquet D)) ⊆ closedApexBall r := by
  refine closure_minimal (fun x hx ↦ ?_) (isClosed_closedApexBall hr)
  cases x with
  | apex => trivial
  | base _ => exact hx.elim
  | petal _ _ => exact le_of_lt (by simpa using hx)

/-- `baseNbhd V ε` is open whenever `V` is open and `0 < ε`. -/
theorem isOpen_baseNbhd {V : Set D} (hV : IsOpen V) {ε : ℝ} (hε : 0 < ε) :
    IsOpen (baseNbhd V ε) := by
  refine ⟨fun h ↦ h.elim, fun d hd ↦
    ⟨V, hV, hd, ε, hε, fun _ hx ↦ hx, fun _ hx _ hz ↦ ⟨hx, hz⟩⟩, fun d ↦ ?_⟩
  have hpre : petal d ⁻¹' baseNbhd V ε =
      { _z : KInner | d ∈ V } ∩ { z : KInner | dist z.val kBase < ε } := rfl
  rw [hpre]
  exact isOpen_const.inter
    (isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const)

/-- `closedBaseNbhd F ε` is closed whenever `F` is closed and `ε < d0`. -/
theorem isClosed_closedBaseNbhd {F : Set D} (hF : IsClosed F) {ε : ℝ} (hε : ε < d0) :
    IsClosed (closedBaseNbhd F ε) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun _ ↦ ⟨d0 - ε, sub_pos.2 hε, fun _ z hz hmem ↦ ?_⟩, fun d hd ↦ ?_, fun d ↦ ?_⟩
  · have hle : dist z.val kBase ≤ ε := hmem.2
    have htri : d0 ≤ dist z.val kBase + dist z.val kApex := by
      simpa [d0, dist_comm] using dist_triangle kBase z.val kApex
    linarith
  · refine ⟨Fᶜ, hF.isOpen_compl, hd, 1, one_pos, fun _ hx ↦ hx,
      fun _ hx _ _ hmem ↦ hx hmem.1⟩
  · have hpre : petal d ⁻¹' (closedBaseNbhd F ε)ᶜ =
        { _z : KInner | d ∉ F } ∪ { z : KInner | ε < dist z.val kBase } := by
      ext z
      simp only [mem_preimage, mem_compl_iff, mem_closedBaseNbhd_petal, mem_union, mem_ofPred_eq,
        not_and, not_le]
      tauto
    rw [hpre]
    exact isOpen_const.union
      (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const))

/-- `closure (baseNbhd V ε) ⊆ closedBaseNbhd (closure V) ε` whenever `ε < d0`. -/
theorem closure_baseNbhd_subset {V : Set D} {ε : ℝ} (hε : ε < d0) :
    closure (baseNbhd V ε) ⊆ closedBaseNbhd (closure V) ε := by
  refine closure_minimal (fun x hx ↦ ?_) (isClosed_closedBaseNbhd isClosed_closure hε)
  cases x with
  | apex => exact hx.elim
  | base d => exact subset_closure hx
  | petal d z => exact ⟨subset_closure hx.1, le_of_lt hx.2⟩

/-- `strip V` is open whenever `V` is open in `D`. -/
theorem isOpen_strip {V : Set D} (hV : IsOpen V) : IsOpen (strip V) := by
  refine ⟨fun h ↦ h.elim, fun d hd ↦ ⟨V, hV, hd, 1, one_pos, fun _ hx ↦ hx, fun _ hx _ _ ↦ hx⟩,
    fun _ ↦ isOpen_const⟩

/-- A closed metric ball inside a single petal `d` is closed in `KnasterDowkerBouquet D` provided
its radius stays strictly below the distances to `kApex` and `kBase`. -/
theorem isClosed_petal_closedBall (d : D) (z : KInner) {δ : ℝ}
    (hδ1 : δ < dist z.val kApex) (hδ2 : δ < dist z.val kBase) :
    IsClosed (petal d '' Metric.closedBall z δ : Set (KnasterDowkerBouquet D)) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun _ ↦ ?_, fun x _ ↦ ?_, fun d' ↦ ?_⟩
  · refine ⟨dist z.val kApex - δ, sub_pos.2 hδ1, fun d' w hw hmem ↦ ?_⟩
    obtain ⟨w', hw', heq⟩ := hmem
    injection heq with _ hweq
    subst hweq
    have hle : dist w'.val z.val ≤ δ := hw'
    have htri : dist z.val kApex ≤ dist w'.val z.val + dist w'.val kApex := by
      simpa [dist_comm] using dist_triangle z.val w'.val kApex
    linarith
  · refine ⟨univ, isOpen_univ, trivial, dist z.val kBase - δ, sub_pos.2 hδ2, ?_, ?_⟩
    · rintro y _ ⟨w', _, heq⟩
      cases heq
    · rintro y _ w hw ⟨w', hw', heq⟩
      injection heq with _ hweq
      subst hweq
      have hle : dist w'.val z.val ≤ δ := hw'
      have htri : dist z.val kBase ≤ dist w'.val z.val + dist w'.val kBase := by
        simpa [dist_comm] using dist_triangle z.val w'.val kBase
      linarith
  · by_cases hd' : d' = d
    · subst hd'
      have hpre : petal d' ⁻¹' (petal d' '' Metric.closedBall z δ)ᶜ = (Metric.closedBall z δ)ᶜ := by
        ext w
        simp [(petal_injective d').mem_set_image]
      rw [hpre]
      exact Metric.isClosed_closedBall.isOpen_compl
    · have hpre : petal d' ⁻¹' (petal d '' Metric.closedBall z δ)ᶜ = univ := by
        ext w
        simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
        rintro ⟨w', _, heq⟩
        injection heq with hdeq _
        exact hd' hdeq.symm
      rw [hpre]
      exact isOpen_univ

/-! ### Embeddings of the base space and open petals -/

/-- `base : D → KnasterDowkerBouquet D` is a closed embedding. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base : D → KnasterDowkerBouquet D) := by
  refine ⟨⟨⟨?_⟩, base_injective⟩, ?_⟩
  · ext V
    rw [isOpen_induced_iff]
    refine ⟨fun hV ↦ ⟨baseNbhd V (d0 / 2), isOpen_baseNbhd hV (half_pos d0_pos), rfl⟩, ?_⟩
    rintro ⟨U, hU, rfl⟩
    exact hU.preimage continuous_base
  · rw [← isOpen_compl_iff]
    refine ⟨fun _ ↦ ⟨1, one_pos, fun d z _ hmem ↦ by rcases hmem with ⟨_, h⟩; cases h⟩,
      fun d hd ↦ (hd (mem_range_self d)).elim, fun d ↦ ?_⟩
    have hpre : petal d ⁻¹' (range base)ᶜ = univ := by
      ext z
      simp only [mem_preimage, mem_compl_iff, mem_range, mem_univ, iff_true]
      rintro ⟨_, h⟩
      cases h
    rw [hpre]
    exact isOpen_univ

/-- Each petal inclusion `petal d : KInner → KnasterDowkerBouquet D` is an open embedding. -/
theorem isOpenEmbedding_petal (d : D) :
    IsOpenEmbedding (petal d : KInner → KnasterDowkerBouquet D) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_petal d)
    (petal_injective d) fun P hP ↦ ?_
  refine ⟨?_, ?_, fun d' ↦ ?_⟩
  · rintro ⟨_, _, h⟩; cases h
  · rintro _ ⟨_, _, h⟩; cases h
  · by_cases hd' : d' = d
    · subst hd'
      rwa [preimage_image_eq _ (petal_injective d')]
    · have hpre : petal d' ⁻¹' (petal d '' P) = ∅ := by
        ext z
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨w, _, h⟩
        injection h with hdeq _
        exact hd' hdeq.symm
      rw [hpre]
      exact isOpen_empty

/-! ### Connectedness and dispersion point -/

/-- Each fan inclusion `iota d : K → KnasterDowkerBouquet D` is continuous. -/
theorem continuous_iota (d : D) : Continuous (iota d) := by
  rw [continuous_def]
  intro U hU
  rw [Metric.isOpen_iff]
  intro z hz
  by_cases h1 : z = kApex
  · subst h1
    have hapex : apex ∈ U := by simpa [iota] using hz
    obtain ⟨r, hr, hUr⟩ := hU.1 hapex
    refine ⟨min r d0, lt_min hr d0_pos, fun w hw ↦ ?_⟩
    rw [Metric.mem_ball] at hw
    by_cases hw1 : w = kApex
    · simpa [iota, hw1] using hapex
    · have hw2 : w ≠ kBase := by
        intro heq
        subst heq
        have : d0 < min r d0 := hw
        exact not_lt_of_ge (min_le_right r d0) this
      have hlt : dist w kApex < r := lt_of_lt_of_le hw (min_le_left r d0)
      simpa [iota, hw1, hw2] using hUr d ⟨w, hw1, hw2⟩ hlt
  · by_cases h2 : z = kBase
    · subst h2
      have hbase : base d ∈ U := by simpa [iota, kBase_ne_kApex] using hz
      obtain ⟨V, _, hdV, ε, hε, _, hp⟩ := hU.2.1 d hbase
      refine ⟨min ε d0, lt_min hε d0_pos, fun w hw ↦ ?_⟩
      rw [Metric.mem_ball] at hw
      by_cases hw2 : w = kBase
      · simp [iota, kBase_ne_kApex, hw2, hbase]
      · have hw1 : w ≠ kApex := by
          intro heq
          subst heq
          have : d0 < min ε d0 := by rw [dist_comm] at hw; exact hw
          exact not_lt_of_ge (min_le_right ε d0) this
        have hlt : dist w kBase < ε := lt_of_lt_of_le hw (min_le_left ε d0)
        simpa [iota, hw1, hw2] using hp d hdV ⟨w, hw1, hw2⟩ hlt
    · have hpet : petal d ⟨z, h1, h2⟩ ∈ U := by simpa [iota, h1, h2] using hz
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 (hU.2.2 d) ⟨z, h1, h2⟩ hpet
      let δ' : ℝ := min δ (min (dist z kApex) (dist z kBase))
      have hδ'_pos : 0 < δ' := lt_min hδ (lt_min (dist_pos.2 h1) (dist_pos.2 h2))
      refine ⟨δ', hδ'_pos, fun w hw ↦ ?_⟩
      rw [Metric.mem_ball] at hw
      have hw1 : w ≠ kApex := by
        intro heq; subst heq
        have : dist kApex z < dist z kApex :=
          lt_of_lt_of_le hw ((min_le_right _ _).trans (min_le_left _ _))
        rw [dist_comm] at this
        exact lt_irrefl _ this
      have hw2 : w ≠ kBase := by
        intro heq; subst heq
        have : dist kBase z < dist z kBase :=
          lt_of_lt_of_le hw ((min_le_right _ _).trans (min_le_right _ _))
        rw [dist_comm] at this
        exact lt_irrefl _ this
      have hmem : (⟨w, hw1, hw2⟩ : KInner) ∈ Metric.ball ⟨z, h1, h2⟩ δ := by
        rw [Metric.mem_ball]
        exact lt_of_lt_of_le hw (min_le_left _ _)
      simpa [iota, hw1, hw2] using hball hmem

/-- `KnasterDowkerBouquet D` is always preconnected (hence connected). -/
instance instPreconnectedSpace : PreconnectedSpace (KnasterDowkerBouquet D) := by
  by_cases hD : Nonempty D
  · refine ⟨?_⟩
    have huniv : (univ : Set (KnasterDowkerBouquet D)) = ⋃₀ (range fun d : D ↦ range (iota d)) := by
      ext x
      simp only [mem_univ, mem_sUnion, mem_range, exists_exists_eq_and, true_iff]
      cases x with
      | apex =>
        obtain ⟨d⟩ := hD
        exact ⟨d, kApex, iota_kApex d⟩
      | base d => exact ⟨d, kBase, iota_kBase d⟩
      | petal d z => exact ⟨d, z.val, iota_of_inner d z⟩
    rw [huniv]
    have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
    refine isPreconnected_sUnion (apex : KnasterDowkerBouquet D) _ ?_ ?_
    · rintro _ ⟨d, rfl⟩
      exact ⟨kApex, iota_kApex d⟩
    · rintro _ ⟨d, rfl⟩
      exact isPreconnected_range (continuous_iota d)
  · have : Subsingleton (KnasterDowkerBouquet D) := by
      refine ⟨fun x y ↦ ?_⟩
      cases x with
      | apex =>
        cases y with
        | apex => rfl
        | base d => exact (hD ⟨d⟩).elim
        | petal d _ => exact (hD ⟨d⟩).elim
      | base d => exact (hD ⟨d⟩).elim
      | petal d _ => exact (hD ⟨d⟩).elim
    exact ⟨(Set.subsingleton_of_subsingleton (s := univ)).isPreconnected⟩

/-- `KnasterDowkerBouquet D` is connected. -/
instance instConnectedSpace : ConnectedSpace (KnasterDowkerBouquet D) :=
  ⟨inferInstance⟩

/-- Projection from `{apex}ᶜ` to the base index `D`. -/
def projBase : ({apex}ᶜ : Set (KnasterDowkerBouquet D)) → D
  | ⟨apex, h⟩ => (h rfl).elim
  | ⟨base d, _⟩ => d
  | ⟨petal d _, _⟩ => d

/-- `projBase` is continuous, since preimages of open sets are traces of open strips. -/
theorem continuous_projBase :
    Continuous (projBase : ({apex}ᶜ : Set (KnasterDowkerBouquet D)) → D) := by
  rw [continuous_def]
  intro V hV
  have hpre : projBase ⁻¹' V = Subtype.val ⁻¹' strip V := by
    ext ⟨x, hx⟩
    cases x with
    | apex => exact (hx rfl).elim
    | base d => rfl
    | petal d z => rfl
  rw [hpre]
  exact (isOpen_strip hV).preimage continuous_subtypeVal

/-- Projection from `{apex}ᶜ` to the punctured Knaster–Kuratowski fan `{kApex}ᶜ`. -/
def projFan : ({apex}ᶜ : Set (KnasterDowkerBouquet D)) → ({kApex}ᶜ : Set K)
  | ⟨apex, h⟩ => (h rfl).elim
  | ⟨base _, _⟩ => ⟨kBase, kBase_ne_kApex⟩
  | ⟨petal _ z, _⟩ => ⟨z.val, z.property.1⟩

/-- `projFan` is continuous. -/
theorem continuous_projFan :
    Continuous (projFan : ({apex}ᶜ : Set (KnasterDowkerBouquet D)) → ({kApex}ᶜ : Set K)) := by
  rw [continuous_def]
  intro U hU
  let W : Set (KnasterDowkerBouquet D) :=
    { x | match x with
      | apex => False
      | base _ => (⟨kBase, kBase_ne_kApex⟩ : ({kApex}ᶜ : Set K)) ∈ U
      | petal _ z => (⟨z.val, z.property.1⟩ : ({kApex}ᶜ : Set K)) ∈ U }
  have hW_open : IsOpen W := by
    refine ⟨fun h ↦ h.elim, fun d hd ↦ ?_, fun _ ↦ ?_⟩
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU ⟨kBase, kBase_ne_kApex⟩ hd
      refine ⟨univ, isOpen_univ, trivial, ε, hε, fun _ _ ↦ hd, fun _ _ z hz ↦ ?_⟩
      exact hball (by rw [Metric.mem_ball, Subtype.dist_eq]; exact hz)
    · exact hU.preimage (continuous_subtypeVal.subtype_mk _)
  have hpre : projFan ⁻¹' U = Subtype.val ⁻¹' W := by
    ext ⟨x, hx⟩
    cases x with
    | apex => exact (hx rfl).elim
    | base d => rfl
    | petal d z => rfl
  rw [hpre]
  exact hW_open.preimage continuous_subtypeVal

/-- Removing `apex` leaves a totally disconnected subspace whenever `D` is totally disconnected. -/
theorem isTotallyDisconnected_compl_apex [TotallyDisconnectedSpace D] :
    IsTotallyDisconnected ({apex}ᶜ : Set (KnasterDowkerBouquet D)) := by
  rw [← totallyDisconnectedSpace_subtype_iff]
  have : TotallyDisconnectedSpace ({kApex}ᶜ : Set K) :=
    KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
  refine totallyDisconnectedSpace_of_injective
    (f := fun x : ({apex}ᶜ : Set (KnasterDowkerBouquet D)) ↦ (projBase x, projFan x))
    (continuous_projBase.prodMk continuous_projFan) ?_
  rintro ⟨x, hx⟩ ⟨y, hy⟩ h
  have hb : projBase ⟨x, hx⟩ = projBase ⟨y, hy⟩ := congrArg Prod.fst h
  have hf : projFan ⟨x, hx⟩ = projFan ⟨y, hy⟩ := congrArg Prod.snd h
  cases x with
  | apex => exact (hx rfl).elim
  | base d₁ =>
    cases y with
    | apex => exact (hy rfl).elim
    | base d₂ =>
      change d₁ = d₂ at hb
      subst hb; rfl
    | petal d₂ z₂ =>
      have hk : kBase = z₂.val := congrArg (fun p : ({kApex}ᶜ : Set K) ↦ p.val) hf
      exact (z₂.property.2 hk.symm).elim
  | petal d₁ z₁ =>
    cases y with
    | apex => exact (hy rfl).elim
    | base d₂ =>
      have hk : z₁.val = kBase := congrArg (fun p : ({kApex}ᶜ : Set K) ↦ p.val) hf
      exact (z₁.property.2 hk).elim
    | petal d₂ z₂ =>
      change d₁ = d₂ at hb
      have hz : z₁ = z₂ := Subtype.ext (congrArg (fun p : ({kApex}ᶜ : Set K) ↦ p.val) hf)
      subst hb; subst hz; rfl

/-- `KnasterDowkerBouquet D` has `apex` as a dispersion point whenever `D` is totally
disconnected. -/
instance hasDispersionPoint [TotallyDisconnectedSpace D] :
    HasDispersionPoint (KnasterDowkerBouquet D) where
  isPreconnected_univ := isPreconnected_univ
  exists_point := ⟨apex, isTotallyDisconnected_compl_apex⟩

/-- `KnasterDowkerBouquet D` is not locally connected whenever `D` is nonempty. -/
theorem not_locallyConnectedSpace [Nonempty D] :
    ¬LocallyConnectedSpace (KnasterDowkerBouquet D) := by
  intro _
  obtain ⟨d⟩ := ‹Nonempty D›
  have : LocallyConnectedSpace (range (petal d : KInner → KnasterDowkerBouquet D)) :=
    (isOpenEmbedding_petal d).isOpen_range.locallyConnectedSpace
  have : LocallyConnectedSpace KInner :=
    (Homeomorph.locallyConnectedSpace_iff (isOpenEmbedding_petal d).toHomeomorph).2 inferInstance
  exact not_locallyConnectedSpace_of_not_discreteTopology not_discreteTopology_kInner inferInstance

/-! ### Continuous bump functions -/

/-- `apexBump r` is continuous whenever `0 < r < d0`. -/
theorem continuous_apexBump {r : ℝ} (hr0 : 0 < r) (hr1 : r < d0) :
    Continuous (apexBump r : KnasterDowkerBouquet D → ℝ) := by
  rw [continuous_iff_continuousAt]
  intro x
  cases x with
  | apex =>
    rw [Metric.continuousAt_iff']
    intro η hη
    let ρ : ℝ := min r (η * r)
    have hρ : 0 < ρ := lt_min hr0 (mul_pos hη hr0)
    refine Filter.mem_of_superset ((isOpen_apexBall hρ).mem_nhds trivial) fun y hy ↦ ?_
    cases y with
    | apex => simpa [apexBump] using hη
    | base _ => exact hy.elim
    | petal d z =>
      have hdist : dist z.val kApex < η * r :=
        lt_of_lt_of_le ((mem_apexBall_petal ρ d z).1 hy) (min_le_right _ _)
      have hdiv_nonneg : 0 ≤ dist z.val kApex / r := div_nonneg dist_nonneg hr0.le
      have hdiv_lt : dist z.val kApex / r < η := (div_lt_iff₀ hr0).2 hdist
      have hmin_nonneg : 0 ≤ min 1 (dist z.val kApex / r) := le_min zero_le_one hdiv_nonneg
      have hmin_lt : min 1 (dist z.val kApex / r) < η := lt_of_le_of_lt (min_le_right _ _) hdiv_lt
      change dist (apexBump r (petal d z)) (apexBump r apex) < η
      rw [Real.dist_eq, apexBump, apexBump, sub_zero, abs_of_nonneg hmin_nonneg]
      exact hmin_lt
  | base d =>
    refine (continuousAt_const (y := (1 : ℝ))).congr (Filter.eventuallyEq_of_mem
      ((isOpen_baseNbhd isOpen_univ (sub_pos.2 hr1)).mem_nhds trivial) fun y hy ↦ ?_)
    cases y with
    | apex => exact hy.elim
    | base _ => rfl
    | petal _ z =>
      have hz : dist z.val kBase < d0 - r := hy.2
      have htri : d0 ≤ dist z.val kBase + dist z.val kApex := by
        simpa [d0, dist_comm] using dist_triangle kBase z.val kApex
      have hge : 1 ≤ dist z.val kApex / r := (one_le_div hr0).2 (by linarith)
      change (1 : ℝ) = min 1 (dist z.val kApex / r)
      exact (min_eq_left hge).symm
  | petal d z =>
    have hcomp : Continuous (apexBump r ∘ petal d) :=
      continuous_const.min ((continuous_subtypeVal.dist continuous_const).div_const r)
    exact ((isOpenEmbedding_petal d).continuousAt_iff).1 hcomp.continuousAt

/-- `KnasterDowkerBouquet D` is not strongly connected whenever `D` is nonempty. -/
theorem not_stronglyConnectedSpace [Nonempty D] :
    ¬StronglyConnectedSpace (KnasterDowkerBouquet D) := by
  intro hsc
  obtain ⟨d⟩ := ‹Nonempty D›
  have hf : Continuous (apexBump (d0 / 2) : KnasterDowkerBouquet D → ℝ) :=
    continuous_apexBump (half_pos d0_pos) (half_lt_self d0_pos)
  have heq := hsc.apply_eq_apply ⟨apexBump (d0 / 2), hf⟩ apex (base d)
  change (0 : ℝ) = 1 at heq
  norm_num at heq

/-- Lift a continuous function `f : C(D, unitInterval)` to a continuous `[0, 1]`-valued function on
`KnasterDowkerBouquet D` taking value `1` at `apex` and outside the `ε`-collar of `base`. -/
def baseLift (f : C(D, unitInterval)) (ε : ℝ) : KnasterDowkerBouquet D → ℝ
  | apex => 1
  | base d => (f d : ℝ)
  | petal d z => max (f d : ℝ) (min 1 (dist z.val kBase / ε))

/-- `baseLift f ε` is continuous whenever `0 < ε < d0`. -/
theorem continuous_baseLift (f : C(D, unitInterval)) {ε : ℝ} (hε0 : 0 < ε) (hε1 : ε < d0) :
    Continuous (baseLift f ε) := by
  rw [continuous_iff_continuousAt]
  intro x
  cases x with
  | apex =>
    refine (continuousAt_const (y := (1 : ℝ))).congr (Filter.eventuallyEq_of_mem
      ((isOpen_apexBall (sub_pos.2 hε1)).mem_nhds trivial) fun y hy ↦ ?_)
    cases y with
    | apex => rfl
    | base _ => exact hy.elim
    | petal d z =>
      have hz : dist z.val kApex < d0 - ε := by simpa using hy
      have htri : d0 ≤ dist z.val kBase + dist z.val kApex := by
        simpa [d0, dist_comm] using dist_triangle kBase z.val kApex
      have hge : 1 ≤ dist z.val kBase / ε := (one_le_div hε0).2 (by linarith)
      have hfd : (f d : ℝ) ≤ 1 := (f d).property.2
      change (1 : ℝ) = max (f d : ℝ) (min 1 (dist z.val kBase / ε))
      rw [min_eq_left hge, max_eq_right hfd]
  | base d =>
    rw [Metric.continuousAt_iff']
    intro η hη
    have hf_cont : Continuous (fun y : D ↦ (f y : ℝ)) := continuous_subtypeVal.comp f.continuous
    let V : Set D := (fun y : D ↦ (f y : ℝ)) ⁻¹' Metric.ball (f d : ℝ) η
    have hV : IsOpen V := Metric.isOpen_ball.preimage hf_cont
    have hdV : d ∈ V := Metric.mem_ball_self hη
    let δ : ℝ := min ε (η * ε)
    have hδ : 0 < δ := lt_min hε0 (mul_pos hη hε0)
    refine Filter.mem_of_superset ((isOpen_baseNbhd hV hδ).mem_nhds hdV) fun y hy ↦ ?_
    cases y with
    | apex => exact hy.elim
    | base x => exact hy
    | petal x z =>
      have hx_ball : |(f x : ℝ) - (f d : ℝ)| < η := by
        simpa [V, Metric.mem_ball, Real.dist_eq] using hy.1
      have hfd_nonneg : 0 ≤ (f d : ℝ) := (f d).property.1
      have hdist_lt : dist z.val kBase < η * ε := lt_of_lt_of_le hy.2 (min_le_right _ _)
      have hdiv_lt : dist z.val kBase / ε < η := (div_lt_iff₀ hε0).2 hdist_lt
      have hm_lt : min 1 (dist z.val kBase / ε) < η := lt_of_le_of_lt (min_le_right _ _) hdiv_lt
      change dist (baseLift f ε (petal x z)) (baseLift f ε (base d)) < η
      rw [Real.dist_eq, baseLift, baseLift, abs_lt]
      have h1 : (f d : ℝ) - η < (f x : ℝ) := by linarith [(abs_lt.1 hx_ball).1]
      have h2 : (f x : ℝ) < (f d : ℝ) + η := by linarith [(abs_lt.1 hx_ball).2]
      constructor
      · linarith [le_max_left (f x : ℝ) (min 1 (dist z.val kBase / ε))]
      · have hmax : max (f x : ℝ) (min 1 (dist z.val kBase / ε)) < (f d : ℝ) + η :=
          max_lt h2 (by linarith)
        linarith
  | petal d z =>
    have hcomp : Continuous (baseLift f ε ∘ petal d) :=
      continuous_const.max (continuous_const.min
        ((continuous_subtypeVal.dist continuous_const).div_const ε))
    exact ((isOpenEmbedding_petal d).continuousAt_iff).1 hcomp.continuousAt

/-- `baseLift f ε` takes values in `[0, 1]`. -/
theorem baseLift_mem_unitInterval (f : C(D, unitInterval)) (ε : ℝ)
    (x : KnasterDowkerBouquet D) : baseLift f ε x ∈ unitInterval := by
  cases x with
  | apex => exact ⟨zero_le_one, le_rfl⟩
  | base d => exact (f d).property
  | petal d z =>
    exact ⟨le_trans (f d).property.1 (le_max_left _ _),
      max_le (f d).property.2 (min_le_left _ _)⟩

/-- `petalBump d z δ` is continuous whenever `0 < δ < min (dist z.val kApex) (dist z.val kBase)`. -/
theorem continuous_petalBump (d : D) (z : KInner) {δ : ℝ} (hδ0 : 0 < δ)
    (hδ1 : δ < dist z.val kApex) (hδ2 : δ < dist z.val kBase) :
    Continuous (petalBump d z δ) := by
  rw [continuous_iff_continuousAt]
  intro x
  cases x with
  | apex =>
    refine (continuousAt_const (y := (1 : ℝ))).congr (Filter.eventuallyEq_of_mem
      ((isOpen_apexBall (sub_pos.2 hδ1)).mem_nhds trivial) fun y hy ↦ ?_)
    cases y with
    | apex => rfl
    | base _ => exact hy.elim
    | petal d' w =>
      classical
      have hw : dist w.val kApex < dist z.val kApex - δ := by simpa using hy
      change (1 : ℝ) = if d' = d then min 1 (dist w z / δ) else 1
      split_ifs with hd'
      · have htri : dist z.val kApex ≤ dist w.val z.val + dist w.val kApex := by
          simpa [dist_comm] using dist_triangle z.val w.val kApex
        have hge : 1 ≤ dist w z / δ := (one_le_div hδ0).2 (by change δ ≤ dist w.val z.val; linarith)
        exact (min_eq_left hge).symm
      · rfl
  | base x =>
    refine (continuousAt_const (y := (1 : ℝ))).congr (Filter.eventuallyEq_of_mem
      ((isOpen_baseNbhd isOpen_univ (sub_pos.2 hδ2)).mem_nhds trivial) fun y hy ↦ ?_)
    cases y with
    | apex => exact hy.elim
    | base _ => rfl
    | petal d' w =>
      classical
      have hw : dist w.val kBase < dist z.val kBase - δ := hy.2
      change (1 : ℝ) = if d' = d then min 1 (dist w z / δ) else 1
      split_ifs with hd'
      · have htri : dist z.val kBase ≤ dist w.val z.val + dist w.val kBase := by
          simpa [dist_comm] using dist_triangle z.val w.val kBase
        have hge : 1 ≤ dist w z / δ := (one_le_div hδ0).2 (by change δ ≤ dist w.val z.val; linarith)
        exact (min_eq_left hge).symm
      · rfl
  | petal d' w =>
    classical
    have hcomp : Continuous (petalBump d z δ ∘ petal d') := by
      by_cases hd' : d' = d
      · subst hd'
        have heq : petalBump d' z δ ∘ petal d' = fun u : KInner ↦ min 1 (dist u z / δ) := by
          ext u; simp [petalBump]
        rw [heq]
        exact continuous_const.min ((continuous_id.dist continuous_const).div_const δ)
      · have heq : petalBump d z δ ∘ petal d' = fun _ : KInner ↦ (1 : ℝ) := by
          ext u; simp [petalBump, hd']
        rw [heq]
        exact continuous_const
    exact ((isOpenEmbedding_petal d').continuousAt_iff).1 hcomp.continuousAt

/-! ### Separation axioms -/

/-- `KnasterDowkerBouquet D` is Hausdorff whenever `D` is Hausdorff. -/
instance instT2Space [T2Space D] : T2Space (KnasterDowkerBouquet D) where
  t2 x y hxy := by
    cases x with
    | apex =>
      cases y with
      | apex => exact (hxy rfl).elim
      | base d =>
        refine ⟨apexBall (d0 / 2), baseNbhd univ (d0 / 2),
          isOpen_apexBall (half_pos d0_pos), isOpen_baseNbhd isOpen_univ (half_pos d0_pos),
          trivial, trivial, disjoint_left.2 fun w hw1 hw2 ↦ ?_⟩
        cases w with
        | apex => exact hw2.elim
        | base _ => exact hw1.elim
        | petal _ z =>
          have h1 : dist z.val kApex < d0 / 2 := by simpa using hw1
          have h2 : dist z.val kBase < d0 / 2 := hw2.2
          have htri : d0 ≤ dist z.val kBase + dist z.val kApex := by
            simpa [d0, dist_comm] using dist_triangle kBase z.val kApex
          linarith
      | petal d z =>
        let r : ℝ := dist z.val kApex / 2
        have hr : 0 < r := half_pos (dist_kApex_pos z)
        let P : Set KInner := { w : KInner | r < dist w.val kApex }
        have hP : IsOpen P :=
          isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)
        refine ⟨apexBall r, petal d '' P, isOpen_apexBall hr,
          (isOpenEmbedding_petal d).isOpenMap P hP, trivial,
          ⟨z, half_lt_self (dist_kApex_pos z), rfl⟩, disjoint_left.2 ?_⟩
        rintro _ hw1 ⟨w, hwP, rfl⟩
        exact not_lt_of_gt hwP (by simpa using hw1)
    | base d₁ =>
      cases y with
      | apex =>
        refine ⟨baseNbhd univ (d0 / 2), apexBall (d0 / 2),
          isOpen_baseNbhd isOpen_univ (half_pos d0_pos), isOpen_apexBall (half_pos d0_pos),
          trivial, trivial, disjoint_left.2 fun w hw1 hw2 ↦ ?_⟩
        cases w with
        | apex => exact hw1.elim
        | base _ => exact hw2.elim
        | petal _ z =>
          have h1 : dist z.val kBase < d0 / 2 := hw1.2
          have h2 : dist z.val kApex < d0 / 2 := by simpa using hw2
          have htri : d0 ≤ dist z.val kBase + dist z.val kApex := by
            simpa [d0, dist_comm] using dist_triangle kBase z.val kApex
          linarith
      | base d₂ =>
        have hne : d₁ ≠ d₂ := fun h ↦ hxy (congrArg base h)
        obtain ⟨U, V, hU, hV, hd₁, hd₂, hUV⟩ := t2_separation hne
        refine ⟨baseNbhd U (d0 / 2), baseNbhd V (d0 / 2),
          isOpen_baseNbhd hU (half_pos d0_pos), isOpen_baseNbhd hV (half_pos d0_pos),
          hd₁, hd₂, disjoint_left.2 fun w hw1 hw2 ↦ ?_⟩
        cases w with
        | apex => exact hw1.elim
        | base d => exact disjoint_left.1 hUV hw1 hw2
        | petal d _ => exact disjoint_left.1 hUV hw1.1 hw2.1
      | petal d₂ z =>
        let ε : ℝ := dist z.val kBase / 2
        have hε : 0 < ε := half_pos (dist_kBase_pos z)
        let P : Set KInner := { w : KInner | ε < dist w.val kBase }
        have hP : IsOpen P :=
          isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)
        refine ⟨baseNbhd univ ε, petal d₂ '' P, isOpen_baseNbhd isOpen_univ hε,
          (isOpenEmbedding_petal d₂).isOpenMap P hP, trivial,
          ⟨z, half_lt_self (dist_kBase_pos z), rfl⟩, disjoint_left.2 ?_⟩
        rintro _ hw1 ⟨w, hwP, rfl⟩
        exact not_lt_of_gt hwP hw1.2
    | petal d₁ z₁ =>
      cases y with
      | apex =>
        let r : ℝ := dist z₁.val kApex / 2
        have hr : 0 < r := half_pos (dist_kApex_pos z₁)
        let P : Set KInner := { w : KInner | r < dist w.val kApex }
        have hP : IsOpen P :=
          isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)
        refine ⟨petal d₁ '' P, apexBall r, (isOpenEmbedding_petal d₁).isOpenMap P hP,
          isOpen_apexBall hr, ⟨z₁, half_lt_self (dist_kApex_pos z₁), rfl⟩, trivial,
          disjoint_left.2 ?_⟩
        rintro _ ⟨w, hwP, rfl⟩ hw2
        exact not_lt_of_gt hwP (by simpa using hw2)
      | base d₂ =>
        let ε : ℝ := dist z₁.val kBase / 2
        have hε : 0 < ε := half_pos (dist_kBase_pos z₁)
        let P : Set KInner := { w : KInner | ε < dist w.val kBase }
        have hP : IsOpen P :=
          isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)
        refine ⟨petal d₁ '' P, baseNbhd univ ε, (isOpenEmbedding_petal d₁).isOpenMap P hP,
          isOpen_baseNbhd isOpen_univ hε, ⟨z₁, half_lt_self (dist_kBase_pos z₁), rfl⟩, trivial,
          disjoint_left.2 ?_⟩
        rintro _ ⟨w, hwP, rfl⟩ hw2
        exact not_lt_of_gt hwP hw2.2
      | petal d₂ z₂ =>
        by_cases hd : d₁ = d₂
        · subst hd
          have hz : z₁ ≠ z₂ := fun h ↦ hxy (congrArg (petal d₁) h)
          obtain ⟨P, Q, hP, hQ, hz₁, hz₂, hPQ⟩ := t2_separation hz
          exact ⟨petal d₁ '' P, petal d₁ '' Q,
            (isOpenEmbedding_petal d₁).isOpenMap P hP,
            (isOpenEmbedding_petal d₁).isOpenMap Q hQ,
            ⟨z₁, hz₁, rfl⟩, ⟨z₂, hz₂, rfl⟩, disjoint_image_of_injective (petal_injective d₁) hPQ⟩
        · refine ⟨petal d₁ '' univ, petal d₂ '' univ,
            (isOpenEmbedding_petal d₁).isOpenMap univ isOpen_univ,
            (isOpenEmbedding_petal d₂).isOpenMap univ isOpen_univ,
            ⟨z₁, trivial, rfl⟩, ⟨z₂, trivial, rfl⟩, disjoint_left.2 ?_⟩
          rintro _ ⟨_, _, rfl⟩ ⟨_, _, heq⟩
          injection heq with hdeq _
          exact hd hdeq.symm

/-- `KnasterDowkerBouquet D` is Urysohn (`T25Space`) whenever `D` is Urysohn. -/
instance instT25Space [T25Space D] : T25Space (KnasterDowkerBouquet D) := by
  refine t25Space_of_exists_nhds_disjoint_closure fun x y hxy ↦ ?_
  have sep_apex_base : ∀ d : D,
      ∃ s ∈ 𝓝 (apex : KnasterDowkerBouquet D), ∃ t ∈ 𝓝 (base d),
        Disjoint (closure s) (closure t) := fun d ↦ by
    refine ⟨apexBall (d0 / 3), (isOpen_apexBall (by linarith [d0_pos])).mem_nhds trivial,
      baseNbhd univ (d0 / 3), (isOpen_baseNbhd isOpen_univ (by linarith [d0_pos])).mem_nhds trivial,
      ?_⟩
    refine (disjoint_left.2 fun w hw1 hw2 ↦ ?_).mono
      (closure_apexBall_subset (by linarith [d0_pos]))
      (closure_baseNbhd_subset (by linarith [d0_pos]))
    cases w with
    | apex => exact hw2.elim
    | base _ => exact hw1.elim
    | petal _ z =>
      have h1 : dist z.val kApex ≤ d0 / 3 := by simpa using hw1
      have h2 : dist z.val kBase ≤ d0 / 3 := hw2.2
      have htri : d0 ≤ dist z.val kBase + dist z.val kApex := by
        simpa [d0, dist_comm] using dist_triangle kBase z.val kApex
      linarith [d0_pos]
  have sep_apex_petal : ∀ (d : D) (z : KInner),
      ∃ s ∈ 𝓝 (apex : KnasterDowkerBouquet D), ∃ t ∈ 𝓝 (petal d z),
        Disjoint (closure s) (closure t) := fun d z ↦ by
    let r : ℝ := min (d0 / 2) (min (dist z.val kApex) (dist z.val kBase) / 3)
    have hr : 0 < r := lt_min (half_pos d0_pos)
      (by linarith [lt_min (dist_kApex_pos z) (dist_kBase_pos z)])
    have hr_d0 : r < d0 := lt_of_le_of_lt (min_le_left _ _) (half_lt_self d0_pos)
    have hr_apex : r < dist z.val kApex / 2 := by
      have h1 : r ≤ min (dist z.val kApex) (dist z.val kBase) / 3 := min_le_right _ _
      have h2 : min (dist z.val kApex) (dist z.val kBase) ≤ dist z.val kApex := min_le_left _ _
      linarith [dist_kApex_pos z]
    have hr_base : r < dist z.val kBase := by
      have h1 : r ≤ min (dist z.val kApex) (dist z.val kBase) / 3 := min_le_right _ _
      have h2 : min (dist z.val kApex) (dist z.val kBase) ≤ dist z.val kBase := min_le_right _ _
      linarith [dist_kBase_pos z]
    refine ⟨apexBall r, (isOpen_apexBall hr).mem_nhds trivial,
      petal d '' Metric.ball z r,
      ((isOpenEmbedding_petal d).isOpenMap _ Metric.isOpen_ball).mem_nhds
        ⟨z, Metric.mem_ball_self hr, rfl⟩, ?_⟩
    have hcl2 : closure (petal d '' Metric.ball z r) ⊆ petal d '' Metric.closedBall z r :=
      closure_minimal (image_mono Metric.ball_subset_closedBall)
        (isClosed_petal_closedBall d z (by linarith [dist_kApex_pos z]) hr_base)
    refine (disjoint_left.2 ?_).mono (closure_apexBall_subset hr_d0) hcl2
    rintro _ hw1 ⟨w, hw2, rfl⟩
    have h1 : dist w.val kApex ≤ r := by simpa using hw1
    have hle : dist w.val z.val ≤ r := hw2
    have htri : dist z.val kApex ≤ dist w.val z.val + dist w.val kApex := by
      simpa [dist_comm] using dist_triangle z.val w.val kApex
    linarith
  have sep_base_petal : ∀ (d₁ d₂ : D) (z : KInner),
      ∃ s ∈ 𝓝 (base d₁ : KnasterDowkerBouquet D), ∃ t ∈ 𝓝 (petal d₂ z),
        Disjoint (closure s) (closure t) := fun d₁ d₂ z ↦ by
    let r : ℝ := min (d0 / 2) (min (dist z.val kApex) (dist z.val kBase) / 3)
    have hr : 0 < r := lt_min (half_pos d0_pos)
      (by linarith [lt_min (dist_kApex_pos z) (dist_kBase_pos z)])
    have hr_d0 : r < d0 := lt_of_le_of_lt (min_le_left _ _) (half_lt_self d0_pos)
    have hr_apex : r < dist z.val kApex := by
      have h1 : r ≤ min (dist z.val kApex) (dist z.val kBase) / 3 := min_le_right _ _
      have h2 : min (dist z.val kApex) (dist z.val kBase) ≤ dist z.val kApex := min_le_left _ _
      linarith [dist_kApex_pos z]
    have hr_base : r < dist z.val kBase / 2 := by
      have h1 : r ≤ min (dist z.val kApex) (dist z.val kBase) / 3 := min_le_right _ _
      have h2 : min (dist z.val kApex) (dist z.val kBase) ≤ dist z.val kBase := min_le_right _ _
      linarith [dist_kBase_pos z]
    refine ⟨baseNbhd univ r, (isOpen_baseNbhd isOpen_univ hr).mem_nhds trivial,
      petal d₂ '' Metric.ball z r,
      ((isOpenEmbedding_petal d₂).isOpenMap _ Metric.isOpen_ball).mem_nhds
        ⟨z, Metric.mem_ball_self hr, rfl⟩, ?_⟩
    have hcl2 : closure (petal d₂ '' Metric.ball z r) ⊆ petal d₂ '' Metric.closedBall z r :=
      closure_minimal (image_mono Metric.ball_subset_closedBall)
        (isClosed_petal_closedBall d₂ z hr_apex (by linarith [dist_kBase_pos z]))
    refine (disjoint_left.2 ?_).mono (closure_baseNbhd_subset hr_d0) hcl2
    rintro _ hw1 ⟨w, hw2, rfl⟩
    have h1 : dist w.val kBase ≤ r := hw1.2
    have hle : dist w.val z.val ≤ r := hw2
    have htri : dist z.val kBase ≤ dist w.val z.val + dist w.val kBase := by
      simpa [dist_comm] using dist_triangle z.val w.val kBase
    linarith
  cases x with
  | apex =>
    cases y with
    | apex => exact (hxy rfl).elim
    | base d => exact sep_apex_base d
    | petal d z => exact sep_apex_petal d z
  | base d₁ =>
    cases y with
    | apex =>
      obtain ⟨s, hs, t, ht, hst⟩ := sep_apex_base d₁
      exact ⟨t, ht, s, hs, hst.symm⟩
    | base d₂ =>
      have hne : d₁ ≠ d₂ := fun h ↦ hxy (congrArg base h)
      obtain ⟨U, hd₁, hU, V, hd₂, hV, hUV⟩ := exists_open_nhds_disjoint_closure hne
      refine ⟨baseNbhd U (d0 / 2), (isOpen_baseNbhd hU (half_pos d0_pos)).mem_nhds hd₁,
        baseNbhd V (d0 / 2), (isOpen_baseNbhd hV (half_pos d0_pos)).mem_nhds hd₂, ?_⟩
      refine (disjoint_left.2 fun w hw1 hw2 ↦ ?_).mono
        (closure_baseNbhd_subset (half_lt_self d0_pos))
        (closure_baseNbhd_subset (half_lt_self d0_pos))
      cases w with
      | apex => exact hw1.elim
      | base d => exact disjoint_left.1 hUV hw1 hw2
      | petal d _ => exact disjoint_left.1 hUV hw1.1 hw2.1
    | petal d₂ z => exact sep_base_petal d₁ d₂ z
  | petal d₁ z₁ =>
    cases y with
    | apex =>
      obtain ⟨s, hs, t, ht, hst⟩ := sep_apex_petal d₁ z₁
      exact ⟨t, ht, s, hs, hst.symm⟩
    | base d₂ =>
      obtain ⟨s, hs, t, ht, hst⟩ := sep_base_petal d₂ d₁ z₁
      exact ⟨t, ht, s, hs, hst.symm⟩
    | petal d₂ z₂ =>
      let r₁ : ℝ := min (dist z₁.val kApex) (dist z₁.val kBase) / 2
      let r₂ : ℝ := min (dist z₂.val kApex) (dist z₂.val kBase) / 2
      have hr₁ : 0 < r₁ := half_pos (lt_min (dist_kApex_pos z₁) (dist_kBase_pos z₁))
      have hr₂ : 0 < r₂ := half_pos (lt_min (dist_kApex_pos z₂) (dist_kBase_pos z₂))
      have hr₁_a : r₁ < dist z₁.val kApex := by
        have h : min (dist z₁.val kApex) (dist z₁.val kBase) ≤ dist z₁.val kApex := min_le_left _ _
        change min (dist z₁.val kApex) (dist z₁.val kBase) / 2 < dist z₁.val kApex
        linarith [dist_kApex_pos z₁]
      have hr₁_b : r₁ < dist z₁.val kBase := by
        have h : min (dist z₁.val kApex) (dist z₁.val kBase) ≤ dist z₁.val kBase := min_le_right _ _
        change min (dist z₁.val kApex) (dist z₁.val kBase) / 2 < dist z₁.val kBase
        linarith [dist_kBase_pos z₁]
      have hr₂_a : r₂ < dist z₂.val kApex := by
        have h : min (dist z₂.val kApex) (dist z₂.val kBase) ≤ dist z₂.val kApex := min_le_left _ _
        change min (dist z₂.val kApex) (dist z₂.val kBase) / 2 < dist z₂.val kApex
        linarith [dist_kApex_pos z₂]
      have hr₂_b : r₂ < dist z₂.val kBase := by
        have h : min (dist z₂.val kApex) (dist z₂.val kBase) ≤ dist z₂.val kBase := min_le_right _ _
        change min (dist z₂.val kApex) (dist z₂.val kBase) / 2 < dist z₂.val kBase
        linarith [dist_kBase_pos z₂]
      by_cases hd : d₁ = d₂
      · subst hd
        have hz : z₁ ≠ z₂ := fun h ↦ hxy (congrArg (petal d₁) h)
        let r : ℝ := min (dist z₁ z₂ / 3) (min r₁ r₂)
        have hr : 0 < r := lt_min (by linarith [dist_pos.2 hz]) (lt_min hr₁ hr₂)
        have hr_a1 : r < dist z₁.val kApex :=
          lt_of_le_of_lt ((min_le_right _ _).trans (min_le_left _ _)) hr₁_a
        have hr_b1 : r < dist z₁.val kBase :=
          lt_of_le_of_lt ((min_le_right _ _).trans (min_le_left _ _)) hr₁_b
        have hr_a2 : r < dist z₂.val kApex :=
          lt_of_le_of_lt ((min_le_right _ _).trans (min_le_right _ _)) hr₂_a
        have hr_b2 : r < dist z₂.val kBase :=
          lt_of_le_of_lt ((min_le_right _ _).trans (min_le_right _ _)) hr₂_b
        refine ⟨petal d₁ '' Metric.ball z₁ r,
          ((isOpenEmbedding_petal d₁).isOpenMap _ Metric.isOpen_ball).mem_nhds
            ⟨z₁, Metric.mem_ball_self hr, rfl⟩,
          petal d₁ '' Metric.ball z₂ r,
          ((isOpenEmbedding_petal d₁).isOpenMap _ Metric.isOpen_ball).mem_nhds
            ⟨z₂, Metric.mem_ball_self hr, rfl⟩, ?_⟩
        refine (disjoint_left.2 ?_).mono
          (closure_minimal (image_mono Metric.ball_subset_closedBall)
            (isClosed_petal_closedBall d₁ z₁ hr_a1 hr_b1))
          (closure_minimal (image_mono Metric.ball_subset_closedBall)
            (isClosed_petal_closedBall d₁ z₂ hr_a2 hr_b2))
        rintro _ ⟨w₁, hw₁, rfl⟩ ⟨w₂, hw₂, heq⟩
        have hweq : w₂ = w₁ := petal_injective d₁ heq
        subst hweq
        have hle1 : dist w₂ z₁ ≤ r := hw₁
        have hle2 : dist w₂ z₂ ≤ r := hw₂
        have htri : dist z₁ z₂ ≤ dist w₂ z₁ + dist w₂ z₂ := by
          simpa [dist_comm] using dist_triangle z₁ w₂ z₂
        have hr3 : r ≤ dist z₁ z₂ / 3 := min_le_left _ _
        linarith [dist_pos.2 hz]
      · refine ⟨petal d₁ '' Metric.ball z₁ r₁,
          ((isOpenEmbedding_petal d₁).isOpenMap _ Metric.isOpen_ball).mem_nhds
            ⟨z₁, Metric.mem_ball_self hr₁, rfl⟩,
          petal d₂ '' Metric.ball z₂ r₂,
          ((isOpenEmbedding_petal d₂).isOpenMap _ Metric.isOpen_ball).mem_nhds
            ⟨z₂, Metric.mem_ball_self hr₂, rfl⟩, ?_⟩
        refine (disjoint_left.2 ?_).mono
          (closure_minimal (image_mono Metric.ball_subset_closedBall)
            (isClosed_petal_closedBall d₁ z₁ hr₁_a hr₁_b))
          (closure_minimal (image_mono Metric.ball_subset_closedBall)
            (isClosed_petal_closedBall d₂ z₂ hr₂_a hr₂_b))
        rintro _ ⟨_, _, rfl⟩ ⟨_, _, heq⟩
        injection heq with hdeq _
        exact hd hdeq.symm

/-- `KnasterDowkerBouquet D` is regular whenever `D` is regular. -/
instance instRegularSpace [RegularSpace D] : RegularSpace (KnasterDowkerBouquet D) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x U hU ↦ ?_
  obtain ⟨W, hWU, hWopen, hxW⟩ := mem_nhds_iff.1 hU
  cases x with
  | apex =>
    obtain ⟨r, hr, hWr⟩ := hWopen.1 hxW
    let r' : ℝ := min (r / 2) (d0 / 2)
    have hr' : 0 < r' := lt_min (half_pos hr) (half_pos d0_pos)
    have hr'_d0 : r' < d0 := lt_of_le_of_lt (min_le_right _ _) (half_lt_self d0_pos)
    have hr'_r : r' < r := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hr)
    refine ⟨closedApexBall r',
      Filter.mem_of_superset ((isOpen_apexBall hr').mem_nhds trivial) (fun y hy ↦ by
        cases y with
        | apex => trivial
        | base _ => exact hy.elim
        | petal _ _ => exact le_of_lt (by simpa using hy)),
      isClosed_closedApexBall hr'_d0, fun y hy ↦ hWU ?_⟩
    cases y with
    | apex => exact hxW
    | base _ => exact hy.elim
    | petal d z => exact hWr d z (lt_of_le_of_lt (by simpa using hy) hr'_r)
  | base d =>
    obtain ⟨V, hVopen, hdV, ε, hε, hb, hp⟩ := hWopen.2.1 d hxW
    obtain ⟨C, hCnhds, hCclosed, hCV⟩ := exists_mem_nhds_isClosed_subset (hVopen.mem_nhds hdV)
    obtain ⟨V', hV'C, hV'open, hdV'⟩ := mem_nhds_iff.1 hCnhds
    let ε' : ℝ := min (ε / 2) (d0 / 2)
    have hε' : 0 < ε' := lt_min (half_pos hε) (half_pos d0_pos)
    have hε'_d0 : ε' < d0 := lt_of_le_of_lt (min_le_right _ _) (half_lt_self d0_pos)
    have hε'_ε : ε' < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
    refine ⟨closedBaseNbhd C ε',
      Filter.mem_of_superset ((isOpen_baseNbhd hV'open hε').mem_nhds hdV') (fun y hy ↦ by
        cases y with
        | apex => exact hy.elim
        | base x => exact hV'C hy
        | petal x z => exact ⟨hV'C hy.1, le_of_lt hy.2⟩),
      isClosed_closedBaseNbhd hCclosed hε'_d0, fun y hy ↦ hWU ?_⟩
    cases y with
    | apex => exact hy.elim
    | base x => exact hb x (hCV hy)
    | petal x z => exact hp x (hCV hy.1) z (lt_of_le_of_lt hy.2 hε'_ε)
  | petal d z =>
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 (hWopen.2.2 d) z hxW
    let δ' : ℝ := min (δ / 2) (min (dist z.val kApex) (dist z.val kBase) / 2)
    have hδ' : 0 < δ' := lt_min (half_pos hδ)
      (half_pos (lt_min (dist_kApex_pos z) (dist_kBase_pos z)))
    have hδ'_δ : δ' < δ := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ)
    have hδ'_apex : δ' < dist z.val kApex :=
      lt_of_le_of_lt (min_le_right _ _)
        (by linarith [min_le_left (dist z.val kApex) (dist z.val kBase), dist_kApex_pos z])
    have hδ'_base : δ' < dist z.val kBase :=
      lt_of_le_of_lt (min_le_right _ _)
        (by linarith [min_le_right (dist z.val kApex) (dist z.val kBase), dist_kBase_pos z])
    refine ⟨petal d '' Metric.closedBall z δ',
      Filter.mem_of_superset
        (((isOpenEmbedding_petal d).isOpenMap _ Metric.isOpen_ball).mem_nhds
          ⟨z, Metric.mem_ball_self hδ', rfl⟩)
        (image_mono Metric.ball_subset_closedBall),
      isClosed_petal_closedBall d z hδ'_apex hδ'_base, ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    exact hWU (hball (lt_of_le_of_lt hw hδ'_δ))

/-- `KnasterDowkerBouquet D` is functionally Hausdorff whenever `D` is functionally Hausdorff. -/
instance instFunctionallyHausdorffSpace [FunctionallyHausdorffSpace D] :
    FunctionallyHausdorffSpace (KnasterDowkerBouquet D) := by
  classical
  refine functionallyHausdorffSpace_iff_real.2 fun x y hxy ↦ ?_
  have sep_apex : ∀ w : KnasterDowkerBouquet D, apex ≠ w →
      ∃ f : C(KnasterDowkerBouquet D, ℝ), f apex ≠ f w := fun w hw ↦ by
    cases w with
    | apex => exact (hw rfl).elim
    | base d =>
      exact ⟨⟨apexBump (d0 / 2), continuous_apexBump (half_pos d0_pos) (half_lt_self d0_pos)⟩,
        by change (0 : ℝ) ≠ 1; norm_num⟩
    | petal d z =>
      let r : ℝ := min (d0 / 2) (dist z.val kApex / 2)
      have hr0 : 0 < r := lt_min (half_pos d0_pos) (half_pos (dist_kApex_pos z))
      have hr1 : r < d0 := lt_of_le_of_lt (min_le_left _ _) (half_lt_self d0_pos)
      have hge : 1 ≤ dist z.val kApex / r :=
        (one_le_div hr0).2 (le_trans (min_le_right _ _) (by linarith [dist_kApex_pos z]))
      refine ⟨⟨apexBump r, continuous_apexBump hr0 hr1⟩, ?_⟩
      change (0 : ℝ) ≠ min 1 (dist z.val kApex / r)
      rw [min_eq_left hge]
      norm_num
  have sep_base_petal : ∀ (d₁ d₂ : D) (z : KInner),
      ∃ f : C(KnasterDowkerBouquet D, ℝ), f (base d₁) ≠ f (petal d₂ z) := fun d₁ d₂ z ↦ by
    let ε : ℝ := min (d0 / 2) (dist z.val kBase / 2)
    have hε0 : 0 < ε := lt_min (half_pos d0_pos) (half_pos (dist_kBase_pos z))
    have hε1 : ε < d0 := lt_of_le_of_lt (min_le_left _ _) (half_lt_self d0_pos)
    have hge : 1 ≤ dist z.val kBase / ε :=
      (one_le_div hε0).2 (le_trans (min_le_right _ _) (by linarith [dist_kBase_pos z]))
    let f0 : C(D, unitInterval) := ContinuousMap.const D 0
    refine ⟨⟨baseLift f0 ε, continuous_baseLift f0 hε0 hε1⟩, ?_⟩
    change (0 : ℝ) ≠ max 0 (min 1 (dist z.val kBase / ε))
    rw [min_eq_left hge, max_eq_right zero_le_one]
    norm_num
  cases x with
  | apex => exact sep_apex y hxy
  | base d₁ =>
    cases y with
    | apex =>
      obtain ⟨f, hf⟩ := sep_apex (base d₁) hxy.symm
      exact ⟨f, hf.symm⟩
    | base d₂ =>
      have hne : d₁ ≠ d₂ := fun h ↦ hxy (congrArg base h)
      obtain ⟨g, hg1, hg2⟩ := FunctionallyHausdorffSpace.exists_continuousMap d₁ d₂ hne
      refine ⟨⟨baseLift g (d0 / 2),
        continuous_baseLift g (half_pos d0_pos) (half_lt_self d0_pos)⟩, ?_⟩
      change (g d₁ : ℝ) ≠ (g d₂ : ℝ)
      rw [hg1, hg2]
      norm_num
    | petal d₂ z => exact sep_base_petal d₁ d₂ z
  | petal d₁ z₁ =>
    cases y with
    | apex =>
      obtain ⟨f, hf⟩ := sep_apex (petal d₁ z₁) hxy.symm
      exact ⟨f, hf.symm⟩
    | base d₂ =>
      obtain ⟨f, hf⟩ := sep_base_petal d₂ d₁ z₁
      exact ⟨f, hf.symm⟩
    | petal d₂ z₂ =>
      let δ : ℝ :=
        if d₁ = d₂ then min (dist z₁ z₂ / 2) (min (dist z₁.val kApex) (dist z₁.val kBase) / 2)
        else min (dist z₁.val kApex) (dist z₁.val kBase) / 2
      have hδ0 : 0 < δ := by
        dsimp only [δ]
        split_ifs with hd
        · subst hd
          have hz : z₁ ≠ z₂ := fun h ↦ hxy (congrArg (petal d₁) h)
          exact lt_min (half_pos (dist_pos.2 hz))
            (half_pos (lt_min (dist_kApex_pos z₁) (dist_kBase_pos z₁)))
        · exact half_pos (lt_min (dist_kApex_pos z₁) (dist_kBase_pos z₁))
      have hδ1 : δ < dist z₁.val kApex := by
        dsimp only [δ]
        split_ifs
        · exact lt_of_le_of_lt (min_le_right _ _)
            (by linarith [min_le_left (dist z₁.val kApex) (dist z₁.val kBase), dist_kApex_pos z₁])
        · linarith [min_le_left (dist z₁.val kApex) (dist z₁.val kBase), dist_kApex_pos z₁]
      have hδ2 : δ < dist z₁.val kBase := by
        dsimp only [δ]
        split_ifs
        · exact lt_of_le_of_lt (min_le_right _ _)
            (by linarith [min_le_right (dist z₁.val kApex) (dist z₁.val kBase), dist_kBase_pos z₁])
        · linarith [min_le_right (dist z₁.val kApex) (dist z₁.val kBase), dist_kBase_pos z₁]
      refine ⟨⟨petalBump d₁ z₁ δ, continuous_petalBump d₁ z₁ hδ0 hδ1 hδ2⟩, ?_⟩
      change (if d₁ = d₁ then min 1 (dist z₁ z₁ / δ) else 1) ≠
        (if d₂ = d₁ then min 1 (dist z₂ z₁ / δ) else 1)
      simp only [↓reduceIte, dist_self, zero_div, min_eq_right zero_le_one]
      split_ifs with hd
      · subst hd
        have hz : z₁ ≠ z₂ := fun h ↦ hxy (congrArg (petal d₂) h)
        have hle : δ ≤ dist z₁ z₂ / 2 := by
          simp [δ]
        have hge : 1 ≤ dist z₂ z₁ / δ := by
          rw [dist_comm]
          exact (one_le_div hδ0).2 (by linarith [dist_pos.2 hz])
        rw [min_eq_left hge]
        norm_num
      · norm_num

/-- `KnasterDowkerBouquet D` is completely regular whenever `D` is completely regular. -/
instance instCompletelyRegularSpace [CompletelyRegularSpace D] :
    CompletelyRegularSpace (KnasterDowkerBouquet D) where
  completely_regular x F hF hxF := by
    have hopen : IsOpen Fᶜ := hF.isOpen_compl
    cases x with
    | apex =>
      obtain ⟨r, hr, hFr⟩ := hopen.1 hxF
      let r' : ℝ := min r (d0 / 2)
      have hr'0 : 0 < r' := lt_min hr (half_pos d0_pos)
      have hr'1 : r' < d0 := lt_of_le_of_lt (min_le_right _ _) (half_lt_self d0_pos)
      refine ⟨fun y ↦ ⟨apexBump r' y, apexBump_mem_unitInterval hr'0 y⟩,
        (continuous_apexBump hr'0 hr'1).subtype_mk _, Subtype.ext rfl, fun y hyF ↦ Subtype.ext ?_⟩
      cases y with
      | apex => exact (hxF hyF).elim
      | base _ => rfl
      | petal d z =>
        have hnotlt : ¬dist z.val kApex < r' := fun hlt ↦
          hFr d z (lt_of_lt_of_le hlt (min_le_left _ _)) hyF
        have hge : 1 ≤ dist z.val kApex / r' := (one_le_div hr'0).2 (le_of_not_gt hnotlt)
        change min 1 (dist z.val kApex / r') = 1
        exact min_eq_left hge
    | base d =>
      obtain ⟨V, hVopen, hdV, ε, hε, hb, hp⟩ := hopen.2.1 d hxF
      obtain ⟨f, hf_cont, hfd, hfVc⟩ :=
        CompletelyRegularSpace.completely_regular d Vᶜ hVopen.isClosed_compl (not_not.2 hdV)
      let ε' : ℝ := min ε (d0 / 2)
      have hε'0 : 0 < ε' := lt_min hε (half_pos d0_pos)
      have hε'1 : ε' < d0 := lt_of_le_of_lt (min_le_right _ _) (half_lt_self d0_pos)
      let fC : C(D, unitInterval) := ⟨f, hf_cont⟩
      refine ⟨fun y ↦ ⟨baseLift fC ε' y, baseLift_mem_unitInterval fC ε' y⟩,
        (continuous_baseLift fC hε'0 hε'1).subtype_mk _,
        Subtype.ext (by simpa [baseLift, fC] using congrArg Subtype.val hfd),
        fun y hyF ↦ Subtype.ext ?_⟩
      cases y with
      | apex => rfl
      | base x =>
        have hxV : x ∉ V := fun hx ↦ hb x hx hyF
        simpa [baseLift, fC] using congrArg Subtype.val (hfVc hxV)
      | petal x z =>
        change max (f x : ℝ) (min 1 (dist z.val kBase / ε')) = 1
        by_cases hxV : x ∈ V
        · have hnotlt : ¬dist z.val kBase < ε' := fun hlt ↦
            hp x hxV z (lt_of_lt_of_le hlt (min_le_left _ _)) hyF
          have hge : 1 ≤ dist z.val kBase / ε' := (one_le_div hε'0).2 (le_of_not_gt hnotlt)
          rw [min_eq_left hge, max_eq_right (f x).property.2]
        · have hfx : (f x : ℝ) = 1 := congrArg Subtype.val (hfVc hxV)
          rw [hfx, max_eq_left (min_le_left _ _)]
    | petal d z =>
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 (hopen.2.2 d) z hxF
      let δ' : ℝ := min δ (min (dist z.val kApex) (dist z.val kBase) / 2)
      have hδ'0 : 0 < δ' := lt_min hδ (half_pos (lt_min (dist_kApex_pos z) (dist_kBase_pos z)))
      have hδ'1 : δ' < dist z.val kApex :=
        lt_of_le_of_lt (min_le_right _ _)
          (by linarith [min_le_left (dist z.val kApex) (dist z.val kBase), dist_kApex_pos z])
      have hδ'2 : δ' < dist z.val kBase :=
        lt_of_le_of_lt (min_le_right _ _)
          (by linarith [min_le_right (dist z.val kApex) (dist z.val kBase), dist_kBase_pos z])
      refine ⟨fun y ↦ ⟨petalBump d z δ' y, petalBump_mem_unitInterval d z hδ'0 y⟩,
        (continuous_petalBump d z hδ'0 hδ'1 hδ'2).subtype_mk _, Subtype.ext ?_,
        fun y hyF ↦ Subtype.ext ?_⟩
      · classical
        change (if d = d then min 1 (dist z z / δ') else 1) = 0
        simp
      · cases y with
        | apex => rfl
        | base _ => rfl
        | petal d' w =>
          classical
          change (if d' = d then min 1 (dist w z / δ') else 1) = 1
          split_ifs with hd'
          · subst hd'
            have hnotlt : ¬dist w z < δ' := fun hlt ↦
              hball (lt_of_lt_of_le hlt (min_le_left _ _)) hyF
            have hge : 1 ≤ dist w z / δ' := (one_le_div hδ'0).2 (le_of_not_gt hnotlt)
            exact min_eq_left hge
          · rfl

/-! ### Normality and complete normality -/

/-- One-sided half-collar around `A ∩ ({apex} ∪ range base)` inside an open `U₀ ⊆ D` separating
`base ⁻¹' A` from `closure B`, whose fibrewise closure avoids `B`. -/
private theorem exists_half_collar
    {A B : Set (KnasterDowkerBouquet D)} (hAB : Disjoint A (closure B))
    {U₀ : Set D} (hU₀ : IsOpen U₀) (hAU₀ : base ⁻¹' A ⊆ U₀) :
    ∃ O : Set (KnasterDowkerBouquet D), IsOpen O ∧
      (apex ∈ A → apex ∈ O) ∧ (∀ d, base d ∈ A → base d ∈ O) ∧
      (∀ x ∈ O, (apex ∈ A ∧ x ∈ apexBall (d0 / 4)) ∨ x ∈ baseNbhd U₀ (d0 / 4)) ∧
      ∀ d : D, Disjoint (closure (petal d ⁻¹' O)) (petal d ⁻¹' B) := by
  classical
  have hclB_open : IsOpen (closure B)ᶜ := isClosed_closure.isOpen_compl
  have hApex : ∃ r : ℝ, 0 < r ∧ r < d0 / 2 ∧
      (apex ∈ A → Disjoint (apexBall r) (closure B)) := by
    by_cases ha : apex ∈ A
    · have haB : apex ∈ (closure B)ᶜ := disjoint_left.1 hAB ha
      obtain ⟨r, hr, hball⟩ := hclB_open.1 haB
      let r' : ℝ := min r (d0 / 4)
      refine ⟨r', lt_min hr (by linarith [d0_pos]),
        lt_of_le_of_lt (min_le_right _ _) (by linarith [d0_pos]), fun _ ↦ ?_⟩
      refine disjoint_left.2 fun x hx hxB ↦ ?_
      cases x with
      | apex => exact haB hxB
      | base _ => exact hx.elim
      | petal d z =>
        exact hball d z (lt_of_lt_of_le ((mem_apexBall_petal r' d z).1 hx) (min_le_left _ _)) hxB
    · exact ⟨d0 / 4, by linarith [d0_pos], by linarith [d0_pos], fun h ↦ (ha h).elim⟩
  obtain ⟨rA, hrA0, hrA1, hrA_disj⟩ := hApex
  let OApex : Set (KnasterDowkerBouquet D) := if apex ∈ A then apexBall (rA / 2) else ∅
  have hOApex_open : IsOpen OApex := by
    dsimp only [OApex]; split_ifs
    · exact isOpen_apexBall (half_pos hrA0)
    · exact isOpen_empty
  have hBase : ∀ a : { a : D // base a ∈ A },
      ∃ W : Set D, IsOpen W ∧ a.val ∈ W ∧ W ⊆ U₀ ∧
        ∃ ε : ℝ, 0 < ε ∧ ε < d0 / 2 ∧ Disjoint (baseNbhd W ε) (closure B) := by
    intro a
    have haB : base a.val ∈ (closure B)ᶜ := disjoint_left.1 hAB a.property
    obtain ⟨W, hW, haW, ε, hε, hb, hp⟩ := hclB_open.2.1 a.val haB
    refine ⟨W ∩ U₀, hW.inter hU₀, ⟨haW, hAU₀ a.property⟩, inter_subset_right,
      min ε (d0 / 4), lt_min hε (by linarith [d0_pos]),
      lt_of_le_of_lt (min_le_right _ _) (by linarith [d0_pos]), disjoint_left.2 fun x hx hxB ↦ ?_⟩
    cases x with
    | apex => exact hx.elim
    | base d => exact hb d hx.1 hxB
    | petal d z => exact hp d hx.1.1 z (lt_of_lt_of_le hx.2 (min_le_left _ _)) hxB
  choose W hW_open hW_mem hW_sub ε hε0 hε1 hW_disj using hBase
  let OBase : Set (KnasterDowkerBouquet D) := ⋃ a, baseNbhd (W a) (ε a / 2)
  have hOBase_open : IsOpen OBase :=
    isOpen_iUnion fun a ↦ isOpen_baseNbhd (hW_open a) (half_pos (hε0 a))
  refine ⟨OApex ∪ OBase, hOApex_open.union hOBase_open,
    fun ha ↦ Or.inl (by simp [OApex, ha]),
    fun d hd ↦ Or.inr (mem_iUnion.2 ⟨⟨d, hd⟩, hW_mem ⟨d, hd⟩⟩), ?_, ?_⟩
  · rintro x (hxAp | hxBa)
    · left
      dsimp only [OApex] at hxAp
      split_ifs at hxAp with ha
      · refine ⟨ha, ?_⟩
        cases x with
        | apex => trivial
        | base _ => exact hxAp.elim
        | petal d z =>
          have h1 : dist z.val kApex < rA / 2 := (mem_apexBall_petal (rA / 2) d z).1 hxAp
          exact (mem_apexBall_petal (d0 / 4) d z).2 (by linarith)
      · exact hxAp.elim
    · right
      obtain ⟨a, hxa⟩ := mem_iUnion.1 hxBa
      cases x with
      | apex => exact hxa.elim
      | base d => exact hW_sub a hxa
      | petal d z => exact ⟨hW_sub a hxa.1, by linarith [hxa.2, hε1 a]⟩
  · intro d
    rw [preimage_union, closure_union, disjoint_union_left]
    refine ⟨?_, ?_⟩
    · dsimp only [OApex]
      split_ifs with ha
      · have hcl : closure (petal d ⁻¹' apexBall (rA / 2)) ⊆
            { z : KInner | dist z.val kApex ≤ rA / 2 } :=
          closure_minimal (fun _ hz ↦ le_of_lt (by simpa using hz))
            (isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const)
        refine (disjoint_left.2 fun z hz hzB ↦ ?_).mono_left hcl
        have hlt : dist z.val kApex < rA := lt_of_le_of_lt hz (half_lt_self hrA0)
        exact disjoint_left.1 (hrA_disj ha)
          ((mem_apexBall_petal rA d z).2 hlt) (subset_closure hzB)
      · simp
    · rw [disjoint_right]
      intro z hzB hzcl
      have hsub : petal d ⁻¹' OBase ⊆
          { w : KInner | dist w.val kBase ≤ dist z.val kBase / 2 } := by
        intro w hw
        obtain ⟨a, hwa⟩ := mem_iUnion.1 hw
        have hwa1 : d ∈ W a := hwa.1
        have hwlt : dist w.val kBase < ε a / 2 := hwa.2
        have hnotlt : ¬dist z.val kBase < ε a := fun hlt ↦
          disjoint_left.1 (hW_disj a)
            ((mem_baseNbhd_petal (W a) (ε a) d z).2 ⟨hwa1, hlt⟩) (subset_closure hzB)
        have hle : ε a ≤ dist z.val kBase := le_of_not_gt hnotlt
        change dist w.val kBase ≤ dist z.val kBase / 2
        linarith
      have hcl_sub := closure_minimal hsub
        (isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const)
      have hbad : dist z.val kBase ≤ dist z.val kBase / 2 := hcl_sub hzcl
      linarith [dist_kBase_pos z]

/-- Shared separation step for both `NormalSpace` and `CompletelyNormalSpace`: given separated sets
`A` and `B` whose traces on `base` are already separated by disjoint open sets `U₀, V₀ ⊆ D`, extend
this to disjoint open neighbourhoods of `A` and `B` in `KnasterDowkerBouquet D`. -/
private theorem exists_disjoint_open_of_separated_and_base_sep
    {A B : Set (KnasterDowkerBouquet D)}
    (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B))
    {U₀ V₀ : Set D} (hU₀ : IsOpen U₀) (hV₀ : IsOpen V₀) (hUV₀ : Disjoint U₀ V₀)
    (hAU₀ : base ⁻¹' A ⊆ U₀) (hBV₀ : base ⁻¹' B ⊆ V₀) :
    ∃ G_A G_B : Set (KnasterDowkerBouquet D), IsOpen G_A ∧ IsOpen G_B ∧
      A ⊆ G_A ∧ B ⊆ G_B ∧ Disjoint G_A G_B := by
  classical
  obtain ⟨OA, hOA_open, hOA_apex, hOA_base, hOA_sub, hcl_OA_B⟩ :=
    exists_half_collar hBA hU₀ hAU₀
  obtain ⟨OB, hOB_open, hOB_apex, hOB_base, hOB_sub, hcl_OB_A⟩ :=
    exists_half_collar hAB.symm hV₀ hBV₀
  have hO_disj : Disjoint OA OB := by
    rw [disjoint_left]
    intro x hxA hxB
    rcases hOA_sub x hxA with ⟨ha, hxApA⟩ | hxBaA
    · rcases hOB_sub x hxB with ⟨hb, _⟩ | hxBaB
      · exact disjoint_left.1 hBA ha (subset_closure hb)
      · cases x with
        | apex => exact hxBaB.elim
        | base _ => exact hxApA.elim
        | petal d z =>
          have h1 : dist z.val kApex < d0 / 4 := (mem_apexBall_petal (d0 / 4) d z).1 hxApA
          have h2 : dist z.val kBase < d0 / 4 := hxBaB.2
          have htri : d0 ≤ dist z.val kBase + dist z.val kApex := by
            simpa [d0, dist_comm] using dist_triangle kBase z.val kApex
          linarith [d0_pos]
    · rcases hOB_sub x hxB with ⟨_, hxApB⟩ | hxBaB
      · cases x with
        | apex => exact hxBaA.elim
        | base _ => exact hxApB.elim
        | petal d z =>
          have h1 : dist z.val kBase < d0 / 4 := hxBaA.2
          have h2 : dist z.val kApex < d0 / 4 := (mem_apexBall_petal (d0 / 4) d z).1 hxApB
          have htri : d0 ≤ dist z.val kBase + dist z.val kApex := by
            simpa [d0, dist_comm] using dist_triangle kBase z.val kApex
          linarith [d0_pos]
      · cases x with
        | apex => exact hxBaA.elim
        | base d => exact disjoint_left.1 hUV₀ hxBaA hxBaB
        | petal d _ => exact disjoint_left.1 hUV₀ hxBaA.1 hxBaB.1
  have hfibre_sep : ∀ d : D, ∃ P Q : Set KInner, IsOpen P ∧ IsOpen Q ∧
      petal d ⁻¹' A ⊆ P ∧ petal d ⁻¹' B ⊆ Q ∧ Disjoint P Q := fun d ↦ by
    have h1 : Disjoint (closure (petal d ⁻¹' A)) (petal d ⁻¹' B) :=
      (hAB.preimage (petal d)).mono_left ((continuous_petal d).closure_preimage_subset A)
    have h2 : Disjoint (petal d ⁻¹' A) (closure (petal d ⁻¹' B)) :=
      (hBA.preimage (petal d)).mono_right ((continuous_petal d).closure_preimage_subset B)
    exact separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  choose P₀ Q₀ hP₀ hQ₀ hAP₀ hBQ₀ hPQ₀ using hfibre_sep
  let P : D → Set KInner := fun d ↦ P₀ d \ closure (petal d ⁻¹' OB)
  let Q : D → Set KInner := fun d ↦ Q₀ d \ closure (petal d ⁻¹' OA)
  let GA : Set (KnasterDowkerBouquet D) := OA ∪ ⋃ d : D, petal d '' P d
  let GB : Set (KnasterDowkerBouquet D) := OB ∪ ⋃ d : D, petal d '' Q d
  refine ⟨GA, GB,
    hOA_open.union (isOpen_iUnion fun d ↦
      (isOpenEmbedding_petal d).isOpenMap _ ((hP₀ d).sdiff isClosed_closure)),
    hOB_open.union (isOpen_iUnion fun d ↦
      (isOpenEmbedding_petal d).isOpenMap _ ((hQ₀ d).sdiff isClosed_closure)),
    ?_, ?_, ?_⟩
  · intro x hx
    cases x with
    | apex => exact Or.inl (hOA_apex hx)
    | base d => exact Or.inl (hOA_base d hx)
    | petal d z =>
      exact Or.inr (mem_iUnion.2 ⟨d, z, ⟨hAP₀ d hx, disjoint_right.1 (hcl_OB_A d) hx⟩, rfl⟩)
  · intro x hx
    cases x with
    | apex => exact Or.inl (hOB_apex hx)
    | base d => exact Or.inl (hOB_base d hx)
    | petal d z =>
      exact Or.inr (mem_iUnion.2 ⟨d, z, ⟨hBQ₀ d hx, disjoint_right.1 (hcl_OA_B d) hx⟩, rfl⟩)
  · rw [disjoint_left]
    intro x hxA hxB
    rcases hxA with hxOA | hxPA
    · rcases hxB with hxOB | hxQB
      · exact disjoint_left.1 hO_disj hxOA hxOB
      · obtain ⟨d, z, ⟨_, hznot⟩, rfl⟩ := mem_iUnion.1 hxQB
        exact hznot (subset_closure hxOA)
    · obtain ⟨d₁, z₁, ⟨hzP, hznot⟩, rfl⟩ := mem_iUnion.1 hxPA
      rcases hxB with hxOB | hxQB
      · exact hznot (subset_closure hxOB)
      · obtain ⟨d₂, z₂, ⟨hzQ, _⟩, heq⟩ := mem_iUnion.1 hxQB
        injection heq with hdeq hzeq
        subst hdeq; subst hzeq
        exact disjoint_left.1 (hPQ₀ d₂) hzP hzQ

/-- `KnasterDowkerBouquet D` is normal whenever `D` is normal. -/
instance instNormalSpace [NormalSpace D] : NormalSpace (KnasterDowkerBouquet D) where
  normal A B hA hB hAB := by
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ :=
      normal_separation (hA.preimage continuous_base) (hB.preimage continuous_base)
        (hAB.preimage base)
    exact exists_disjoint_open_of_separated_and_base_sep
      (by rwa [hA.closure_eq]) (by rwa [hB.closure_eq]) hU₀ hV₀ hUV₀ hAU₀ hBV₀

/-- `KnasterDowkerBouquet D` is completely normal whenever `D` is completely normal. -/
instance instCompletelyNormalSpace [CompletelyNormalSpace D] :
    CompletelyNormalSpace (KnasterDowkerBouquet D) where
  completely_normal A B hAB hBA := by
    have h1 : Disjoint (closure (base ⁻¹' A)) (base ⁻¹' B) :=
      (hAB.preimage base).mono_left (continuous_base.closure_preimage_subset A)
    have h2 : Disjoint (base ⁻¹' A) (closure (base ⁻¹' B)) :=
      (hBA.preimage base).mono_right (continuous_base.closure_preimage_subset B)
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    exact separatedNhds_iff_disjoint.1
      (exists_disjoint_open_of_separated_and_base_sep hAB hBA hU₀ hV₀ hUV₀ hAU₀ hBV₀)

/-! ### Countable metacompactness -/

/-- `KnasterDowkerBouquet D` is countably metacompact whenever `D` is countably metacompact. -/
instance instCountablyMetacompactSpace [CountablyMetacompactSpace D] :
    CountablyMetacompactSpace (KnasterDowkerBouquet D) := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  -- 1. Cover `apex` with a single open set from `U`.
  obtain ⟨u₀, hu₀U, hapex⟩ := mem_sUnion.1 (hU ▸ mem_univ (apex : KnasterDowkerBouquet D))
  -- 2. Refine the induced countable cover on `base D`.
  obtain ⟨W, hWo, hWcov, hWfin, hWref⟩ :=
    CountablyMetacompactSpace.pointFinite_refinement ((fun u ↦ base ⁻¹' u) '' U)
      (hUc.image _)
      (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_base)
      (eq_univ_of_forall fun d ↦ by
        obtain ⟨u, hu, hd⟩ := mem_sUnion.1 (hU ▸ mem_univ (base d))
        exact mem_sUnion.2 ⟨base ⁻¹' u, mem_image_of_mem _ hu, hd⟩)
  have hWpick : ∀ w : W, ∃ u ∈ U, (w : Set D) ⊆ base ⁻¹' u := fun w ↦ by
    obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hWref w w.property
    exact ⟨u, hu, hsub⟩
  choose uW huWU hWsub using hWpick
  let G : W → Set (KnasterDowkerBouquet D) := fun w ↦ uW w ∩ strip w.val
  have hGopen : ∀ w : W, IsOpen (G w) := fun w ↦
    (hUo (uW w) (huWU w)).inter (isOpen_strip (hWo w w.property))
  -- 3. Refine the induced cover on each metrizable petal `KInner`.
  have hPex : ∀ d : D, ∃ P : Set (Set KInner), (∀ p ∈ P, IsOpen p) ∧ ⋃₀ P = univ ∧
      (∀ z : KInner, { p : P | z ∈ (p : Set KInner) }.Finite) ∧
      ∀ p ∈ P, ∃ u ∈ U, p ⊆ petal d ⁻¹' u := fun d ↦ by
    obtain ⟨P, hPo, hPcov, hPfin, hPref⟩ :=
      CountablyMetacompactSpace.pointFinite_refinement ((fun u ↦ petal d ⁻¹' u) '' U)
        (hUc.image _)
        (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage (continuous_petal d))
        (eq_univ_of_forall fun z ↦ by
          obtain ⟨u, hu, hz⟩ := mem_sUnion.1 (hU ▸ mem_univ (petal d z))
          exact mem_sUnion.2 ⟨petal d ⁻¹' u, mem_image_of_mem _ hu, hz⟩)
    refine ⟨P, hPo, hPcov, hPfin, fun p hp ↦ ?_⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hPref p hp
    exact ⟨u, hu, hsub⟩
  choose P hPo hPcov hPfin hPref using hPex
  let V₁ : Set (Set (KnasterDowkerBouquet D)) := {u₀}
  let V₂ : Set (Set (KnasterDowkerBouquet D)) := range G
  let V₃ : Set (Set (KnasterDowkerBouquet D)) := ⋃ d : D, (fun p ↦ petal d '' p) '' P d
  let V : Set (Set (KnasterDowkerBouquet D)) := V₁ ∪ V₂ ∪ V₃
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro v ((hv | hv) | hv)
    · rw [mem_singleton_iff.1 hv]; exact hUo u₀ hu₀U
    · obtain ⟨w, rfl⟩ := hv; exact hGopen w
    · obtain ⟨d, p, hp, rfl⟩ := mem_iUnion.1 hv
      exact (isOpenEmbedding_petal d).isOpenMap p (hPo d p hp)
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.2 ?_
    cases x with
    | apex => exact ⟨u₀, Or.inl (Or.inl rfl), hapex⟩
    | base d =>
      obtain ⟨w, hwW, hdw⟩ := mem_sUnion.1 (hWcov ▸ mem_univ d)
      exact ⟨G ⟨w, hwW⟩, Or.inl (Or.inr ⟨⟨w, hwW⟩, rfl⟩), hWsub ⟨w, hwW⟩ hdw, hdw⟩
    | petal d z =>
      obtain ⟨p, hpP, hzp⟩ := mem_sUnion.1 (hPcov d ▸ mem_univ z)
      exact ⟨petal d '' p, Or.inr (mem_iUnion.2 ⟨d, p, hpP, rfl⟩), z, hzp, rfl⟩
  · intro x
    refine Set.Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
    have hsub_val : Subtype.val '' { v : V | x ∈ (v : Set (KnasterDowkerBouquet D)) } ⊆
        { v ∈ V₁ | x ∈ v } ∪ { v ∈ V₂ | x ∈ v } ∪ { v ∈ V₃ | x ∈ v } := by
      rintro v ⟨⟨_, (hv | hv) | hv⟩, hx, rfl⟩
      · exact Or.inl (Or.inl ⟨hv, hx⟩)
      · exact Or.inl (Or.inr ⟨hv, hx⟩)
      · exact Or.inr ⟨hv, hx⟩
    refine Set.Finite.subset ?_ hsub_val
    have hfin1 : { v ∈ V₁ | x ∈ v }.Finite :=
      (Set.finite_singleton u₀).subset fun _ hv ↦ hv.1
    refine (hfin1.union ?_).union ?_
    · cases x with
      | apex =>
        have hempty : { v ∈ V₂ | (apex : KnasterDowkerBouquet D) ∈ v } = ∅ := by
          ext v
          simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
          rintro ⟨w, rfl⟩ hmem
          exact hmem.2
        rw [hempty]
        exact finite_empty
      | base d =>
        refine ((hWfin d).image G).subset ?_
        rintro v ⟨⟨w, rfl⟩, hmem⟩
        exact ⟨w, hmem.2, rfl⟩
      | petal d z =>
        refine ((hWfin d).image G).subset ?_
        rintro v ⟨⟨w, rfl⟩, hmem⟩
        exact ⟨w, hmem.2, rfl⟩
    · cases x with
      | apex =>
        have hempty : { v ∈ V₃ | (apex : KnasterDowkerBouquet D) ∈ v } = ∅ := by
          ext v
          simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
          intro hv hmem
          obtain ⟨d, p, _, rfl⟩ := mem_iUnion.1 hv
          obtain ⟨_, _, heq⟩ := hmem
          cases heq
        rw [hempty]
        exact finite_empty
      | base d =>
        have hempty : { v ∈ V₃ | (base d : KnasterDowkerBouquet D) ∈ v } = ∅ := by
          ext v
          simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
          intro hv hmem
          obtain ⟨d', p, _, rfl⟩ := mem_iUnion.1 hv
          obtain ⟨_, _, heq⟩ := hmem
          cases heq
        rw [hempty]
        exact finite_empty
      | petal d z =>
        refine ((hPfin d z).image (fun p : P d ↦ petal d '' p.val)).subset ?_
        rintro v ⟨hv, hmem⟩
        obtain ⟨d', p, hpP, rfl⟩ := mem_iUnion.1 hv
        obtain ⟨z', hz'p, heq⟩ := hmem
        injection heq with hdeq hzeq
        subst hdeq; subst hzeq
        exact ⟨⟨p, hpP⟩, hz'p, rfl⟩
  · rintro v ((hv | hv) | hv)
    · rw [mem_singleton_iff.1 hv]; exact ⟨u₀, hu₀U, subset_rfl⟩
    · obtain ⟨w, rfl⟩ := hv; exact ⟨uW w, huWU w, inter_subset_left⟩
    · obtain ⟨d, p, hp, rfl⟩ := mem_iUnion.1 hv
      obtain ⟨u, huU, hpu⟩ := hPref d p hp
      exact ⟨u, huU, image_subset_iff.2 hpu⟩

/-! ### Closed-subspace reflection of negative properties -/

/-- If `D` is not countably metacompact, neither is `KnasterDowkerBouquet D`. -/
theorem not_countablyMetacompactSpace_of_not (h : ¬CountablyMetacompactSpace D) :
    ¬CountablyMetacompactSpace (KnasterDowkerBouquet D) := fun _ ↦
  h isClosedEmbedding_base.countablyMetacompactSpace

/-- If `D` is not Urysohn (`T25Space`), neither is `KnasterDowkerBouquet D`. -/
theorem not_t25Space_of_not (h : ¬T25Space D) :
    ¬T25Space (KnasterDowkerBouquet D) := fun _ ↦
  h isClosedEmbedding_base.isEmbedding.t25Space

/-- If `D` is not functionally Hausdorff, neither is `KnasterDowkerBouquet D`. -/
theorem not_functionallyHausdorffSpace_of_not (h : ¬FunctionallyHausdorffSpace D) :
    ¬FunctionallyHausdorffSpace (KnasterDowkerBouquet D) := fun _ ↦
  h (FunctionallyHausdorffSpace.of_injective_continuous isClosedEmbedding_base.injective
    isClosedEmbedding_base.continuous)

/-- If `D` is not regular, neither is `KnasterDowkerBouquet D`. -/
theorem not_regularSpace_of_not (h : ¬RegularSpace D) :
    ¬RegularSpace (KnasterDowkerBouquet D) := fun _ ↦
  h isClosedEmbedding_base.isInducing.regularSpace

/-- If `D` is not completely regular, neither is `KnasterDowkerBouquet D`. -/
theorem not_completelyRegularSpace_of_not (h : ¬CompletelyRegularSpace D) :
    ¬CompletelyRegularSpace (KnasterDowkerBouquet D) := fun _ ↦
  h isClosedEmbedding_base.isInducing.completelyRegularSpace

/-- If `D` is not normal, neither is `KnasterDowkerBouquet D`. -/
theorem not_normalSpace_of_not (h : ¬NormalSpace D) :
    ¬NormalSpace (KnasterDowkerBouquet D) := fun _ ↦
  h isClosedEmbedding_base.normalSpace

/-- If `D` is not completely normal, neither is `KnasterDowkerBouquet D`. -/
theorem not_completelyNormalSpace_of_not (h : ¬CompletelyNormalSpace D) :
    ¬CompletelyNormalSpace (KnasterDowkerBouquet D) := fun _ ↦
  h isClosedEmbedding_base.isInducing.completelyNormalSpace

/-- If `D` is not perfectly normal, neither is `KnasterDowkerBouquet D`. -/
theorem not_perfectlyNormalSpace_of_not (h : ¬PerfectlyNormalSpace D) :
    ¬PerfectlyNormalSpace (KnasterDowkerBouquet D) := fun _ ↦
  h isClosedEmbedding_base.isInducing.perfectlyNormalSpace

end KnasterDowkerBouquet

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.OnePointCompletelyNormal
section _Consolidated_017

/-!
# Complete normality of a one-point compactification

A regular space in which the complement of some point is a completely normal open subspace is
completely normal: separated sets avoiding the point are separated inside the complement, and if
the point lies in one of them, regularity separates it from the closure of the other.

Consequently the one-point compactification of a completely normal, Hausdorff, weakly locally
compact space is completely normal: it is compact Hausdorff, hence regular, and the complement of
the point at infinity is the space itself.

## Main statements

* `TopologyByExample.completelyNormalSpace_of_isOpenEmbedding`: the criterion.
* `TopologyByExample.completelyNormalSpace_onePoint`: the one-point compactification.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- **A regular space whose complement of a point is completely normal is completely normal.**
Let `e : Z → Y` be an open embedding of a completely normal space whose range is the complement
of a point `y`. Separated sets of `Y` lose at most `y`; without it they are separated in `Z`, and
if one of them contains `y`, then `y` is not in the closure of the other, from which regularity
separates it. -/
theorem completelyNormalSpace_of_isOpenEmbedding [RegularSpace Y] [CompletelyNormalSpace Z]
    {e : Z → Y} (he : IsOpenEmbedding e) {y : Y} (hrange : range e = {y}ᶜ) :
    CompletelyNormalSpace Y := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  -- the parts of `s` and `t` other than `y` have disjoint neighbourhoods
  have hmain : Disjoint (𝓝ˢ (s \ {y})) (𝓝ˢ (t \ {y})) := by
    have h₁ : Disjoint (closure (e ⁻¹' s)) (e ⁻¹' t) :=
      (hst.preimage e).mono_left (he.continuous.closure_preimage_subset s)
    have h₂ : Disjoint (e ⁻¹' s) (closure (e ⁻¹' t)) :=
      (hts.preimage e).mono_right (he.continuous.closure_preimage_subset t)
    obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h₁ h₂)
    have himage (A : Set Y) : A \ {y} ⊆ e '' (e ⁻¹' A) := by
      rintro a ⟨ha, hay⟩
      obtain ⟨z, rfl⟩ : a ∈ range e := hrange ▸ hay
      exact mem_image_of_mem e ha
    refine separatedNhds_iff_disjoint.1 ⟨e '' U, e '' V, he.isOpenMap U hU, he.isOpenMap V hV,
      (himage s).trans (image_mono hsU), (himage t).trans (image_mono htV), ?_⟩
    exact (disjoint_image_iff he.injective).2 hUV
  have hsplit (A : Set Y) : 𝓝ˢ A ≤ 𝓝ˢ (A \ {y}) ⊔ 𝓝 y := by
    rw [← nhdsSet_singleton, ← nhdsSet_union]
    exact nhdsSet_mono fun a ha ↦ by
      by_cases hay : a = y
      · exact Or.inr hay
      · exact Or.inl ⟨ha, hay⟩
  by_cases hys : y ∈ s
  · -- `y ∉ closure t`, so regularity separates `y` from `t`
    have hyt : Disjoint (𝓝 y) (𝓝ˢ t) := disjoint_nhds_nhdsSet.2 (disjoint_left.1 hts hys)
    have hsub : t ⊆ t \ {y} := fun a ha ↦
      ⟨ha, fun h ↦ disjoint_left.1 hts hys ((mem_singleton_iff.1 h) ▸ subset_closure ha)⟩
    exact Disjoint.mono_left (hsplit s)
      (disjoint_sup_left.2 ⟨hmain.mono_right (nhdsSet_mono hsub), hyt⟩)
  · by_cases hyt : y ∈ t
    · have hys' : Disjoint (𝓝ˢ s) (𝓝 y) := disjoint_nhdsSet_nhds.2 (disjoint_right.1 hst hyt)
      have hsub : s ⊆ s \ {y} := fun a ha ↦ ⟨ha, fun h ↦ hys ((mem_singleton_iff.1 h) ▸ ha)⟩
      exact Disjoint.mono_right (hsplit t)
        (disjoint_sup_right.2 ⟨hmain.mono_left (nhdsSet_mono hsub), hys'⟩)
    · have hs : s = s \ {y} := (sdiff_singleton_eq_self hys).symm
      have ht : t = t \ {y} := (sdiff_singleton_eq_self hyt).symm
      rw [hs, ht]
      exact hmain

/-- **The one-point compactification of a completely normal, Hausdorff, weakly locally compact
space is completely normal.** It is compact and Hausdorff, hence regular, and the space is the
complement of the point at infinity. -/
theorem completelyNormalSpace_onePoint [CompletelyNormalSpace X] [T2Space X]
    [WeaklyLocallyCompactSpace X] : CompletelyNormalSpace (OnePoint X) :=
  completelyNormalSpace_of_isOpenEmbedding isOpenEmbedding_coe (y := ∞) <| by
    ext z
    induction z using OnePoint.rec with
    | infty => simp
    | coe x => simp

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
section _Consolidated_018

/-!
# Closed sets in regular spaces with sigma-locally finite bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Closed sets are Gδ in a regular space with a sigma-locally finite base. -/
theorem isGδ_of_regularSpace_of_sigmaLocallyFiniteBase {X : Type*} [TopologicalSpace X]
    [RegularSpace X] [SigmaLocallyFiniteBase X] {F : Set X} (hF : IsClosed F) : IsGδ F := by
  obtain ⟨B, hB, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let K (n : ℕ) : Set X := ⋃ b : {b : B n // closure (b : Set X) ⊆ Fᶜ}, closure (b.val : Set X)
  have hK (n : ℕ) : IsClosed (K n) :=
    ((hlf n).closure.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  have heq : F = ⋂ n, (K n)ᶜ := by
    ext x
    constructor
    · intro hx
      refine mem_iInter.2 fun n hy ↦ ?_
      obtain ⟨b, hb⟩ := mem_iUnion.1 hy
      exact b.property hb hx
    · intro hx
      by_contra hxf
      obtain ⟨b, hb, hxb, hsub⟩ := hB.exists_closure_subset (hF.isOpen_compl.mem_nhds hxf)
      obtain ⟨n, hn⟩ := mem_iUnion.1 hb
      exact (mem_iInter.1 hx n) (mem_iUnion.2 ⟨⟨⟨b, hn⟩, hsub⟩, subset_closure hxb⟩)
  rw [heq]
  exact .iInter fun n ↦ (hK n).isOpen_compl.isGδ

/-- A regular normal space with a sigma-locally finite base is perfectly normal. -/
theorem perfectlyNormalSpace_of_regularSpace_of_normalSpace_of_sigmaLocallyFiniteBase
    {X : Type*} [TopologicalSpace X] [RegularSpace X] [NormalSpace X] [SigmaLocallyFiniteBase X] :
    PerfectlyNormalSpace X where
  closed_gdelta := fun {_} h ↦ isGδ_of_regularSpace_of_sigmaLocallyFiniteBase h

end TopologyByExample

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.PlaneSeparation
section _Consolidated_019

/-!
# Preparatory separation lemmas for the plane

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.PlaneSeparation

/-- Urysohn separation can be chosen binary on a compact totally disconnected set. -/
theorem exists_continuous_binary_on_compact {X : Type*} [TopologicalSpace X]
    [T2Space X] [NormalSpace X] {K A B : Set X}
    (hK : IsCompact K) (ht : IsTotallyDisconnected K)
    (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    ∃ f : C(X, ℝ), EqOn f 0 A ∧ EqOn f 1 B ∧
      (∀ x ∈ K, f x = 0 ∨ f x = 1) ∧ ∀ x, f x ∈ Icc (0 : ℝ) 1 := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let : TotallyDisconnectedSpace K := totallyDisconnectedSpace_subtype_iff.mpr ht
  obtain ⟨C, hC, hAC, hCB⟩ := exists_clopen_of_closed_subset_open
    (hA.preimage (continuous_subtypeVal : Continuous ((↑) : K → X)))
    ((hB.preimage (continuous_subtypeVal : Continuous ((↑) : K → X))).isOpen_compl)
    (by
      intro x hxA hxB
      exact Set.disjoint_left.mp hd hxA hxB)
  have hC0 : IsClosed (((↑) : K → X) '' C) :=
    hK.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hC.isClosed
  have hC1 : IsClosed (((↑) : K → X) '' Cᶜ) :=
    hK.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hC.compl.isClosed
  have hdisj : Disjoint (A ∪ ((↑) : K → X) '' C)
      (B ∪ ((↑) : K → X) '' Cᶜ) := by
    apply Set.disjoint_left.mpr
    intro x hx hy
    rcases hx with hxA | ⟨y, hyC, rfl⟩
    · rcases hy with hxB | ⟨y, hyC, rfl⟩
      · exact Set.disjoint_left.mp hd hxA hxB
      · exact hyC (hAC hxA)
    · rcases hy with hyB | ⟨z, hzC, he⟩
      · exact hCB hyC hyB
      · have he' : z = y := Subtype.ext he
        exact hzC (he' ▸ hyC)
  obtain ⟨f, hfA, hfB, hf⟩ := exists_continuous_zero_one_of_isClosed
    (hA.union hC0) (hB.union hC1) hdisj
  refine ⟨f, fun x hx ↦ hfA (Or.inl hx), fun x hx ↦ hfB (Or.inl hx), ?_, hf⟩
  intro x hx
  by_cases hxc : (⟨x, hx⟩ : K) ∈ C
  · exact Or.inl (hfA (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩))
  · exact Or.inr (hfB (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩))

/-- Two closed sets can be separated by signs without a zero on a compact
 totally disconnected set. -/
theorem exists_continuous_nonzero_on_compact {X : Type*} [TopologicalSpace X]
    [T2Space X] [NormalSpace X] {K A B : Set X}
    (hK : IsCompact K) (ht : IsTotallyDisconnected K)
    (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    ∃ g : C(X, ℝ), EqOn g (fun _ ↦ -1) A ∧ EqOn g 1 B ∧
      ∀ x ∈ K, g x ≠ 0 := by
  obtain ⟨f, hfA, hfB, hfK, _⟩ := exists_continuous_binary_on_compact hK ht hA hB hd
  let g : C(X, ℝ) := ⟨fun x ↦ 2 * f x - 1, by fun_prop⟩
  refine ⟨g, ?_, ?_, ?_⟩
  · intro x hx
    change 2 * f x - 1 = -1
    rw [hfA hx]
    norm_num
  · intro x hx
    change 2 * f x - 1 = 1
    rw [hfB hx]
    norm_num
  · intro x hx
    change 2 * f x - 1 ≠ 0
    rcases hfK x hx with h | h <;> rw [h] <;> norm_num

/-- Disjoint nonempty open sets admit a continuous signed separator whose zero set
is exactly the complement of their union. -/
theorem exists_signed_separator {X : Type*} [MetricSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty)
    (hd : Disjoint U V) :
    ∃ f : C(X, ℝ), (∀ x ∈ U, 0 < f x) ∧ (∀ x ∈ V, f x < 0) ∧
      ∀ x, f x = 0 ↔ x ∉ U ∪ V := by
  have hUc : Uᶜ.Nonempty := by
    obtain ⟨x, hx⟩ := hVn
    exact ⟨x, fun hxU ↦ Set.disjoint_left.mp hd hxU hx⟩
  have hVc : Vᶜ.Nonempty := by
    obtain ⟨x, hx⟩ := hUn
    exact ⟨x, fun hxV ↦ Set.disjoint_left.mp hd hx hxV⟩
  let f : C(X, ℝ) := ⟨fun x ↦ Metric.infDist x Uᶜ - Metric.infDist x Vᶜ,
    (Metric.continuous_infDist_pt Uᶜ).sub (Metric.continuous_infDist_pt Vᶜ)⟩
  have hp : ∀ x ∈ U, 0 < f x := by
    intro x hx
    have hp := (hU.isClosed_compl.notMem_iff_infDist_pos hUc).mp (by simpa using hx)
    have hz := Metric.infDist_zero_of_mem
      (show x ∈ Vᶜ from fun hxV ↦ Set.disjoint_left.mp hd hx hxV)
    change 0 < Metric.infDist x Uᶜ - Metric.infDist x Vᶜ
    rwa [hz, sub_zero]
  have hn : ∀ x ∈ V, f x < 0 := by
    intro x hx
    have hp := (hV.isClosed_compl.notMem_iff_infDist_pos hVc).mp (by simpa using hx)
    have hz := Metric.infDist_zero_of_mem
      (show x ∈ Uᶜ from fun hxU ↦ Set.disjoint_left.mp hd hxU hx)
    change Metric.infDist x Uᶜ - Metric.infDist x Vᶜ < 0
    rw [hz]
    linarith
  refine ⟨f, hp, hn, fun x ↦ ⟨?_, ?_⟩⟩
  · intro he hx
    rcases hx with hx | hx
    · have := hp x hx
      linarith
    · have := hn x hx
      linarith
  · intro hx
    change Metric.infDist x Uᶜ - Metric.infDist x Vᶜ = 0
    rw [Metric.infDist_zero_of_mem (show x ∈ Uᶜ from fun h ↦ hx (Or.inl h)),
      Metric.infDist_zero_of_mem (show x ∈ Vᶜ from fun h ↦ hx (Or.inr h)), sub_self]

end TopologyByExample.PlaneSeparation

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.PlankNotNormal
section _Consolidated_020

/-!
# Products that are not normal: the plank argument

The classical proof that `ω₁ × (ω₁ + 1)` is not normal separates nothing: the diagonal
`{(x, x)}` and the top edge `ω₁ × {ω₁}` are disjoint closed sets, and any open set `V` around the
top edge contains, above each `x`, a vertical segment `{x} × (b x, ω₁]`. Choosing `x₀ < x₁ < ⋯`
with `x (n + 1)` above `b (x n)`, the points `(x n, x (n + 1))` lie in `V` and converge to the
diagonal point `(z, z)`, where `z` is the supremum; so every open set around the diagonal meets
`V`.

The argument uses only the following: a continuous map `e : X → Y` into a Hausdorff space `Y`
(whose graph plays the diagonal) missing a point `y` of `Y` (whose horizontal line plays the top
edge), such that for every choice of neighbourhoods `N x` of `y`, one for each `x`, some convergent
sequence `u` in `X` has `e (u (n + 1)) ∈ N (u n)` for all `n`. We state it in that form, and
deduce it for a well order `W` without a greatest element in which every countable set is bounded
above, with `Y = WithTop W` (that is, `W + 1`) and `e` the inclusion. The case `W = ω₁` is the
space `ω₁ × (ω₁ + 1)`.

## Main statements

* `TopologyByExample.not_normalSpace_prod_of_forall_exists_tendsto`: the general argument.
* `TopologyByExample.not_normalSpace_prod_withTop`: for a well order `W` with no greatest element
  in which countable sets are bounded above, `W × WithTop W` is not normal.

The case of `ω₁` itself, `TopologyByExample.OmegaOne.not_normalSpace_prod_withTop`, is in
`TopologyByExample.Spaces.OmegaOne`.

## Tags

normal space, product, plank, first uncountable ordinal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- **The plank argument.** Let `e : X → Y` be continuous, with `Y` Hausdorff, and let `y` be a
point of `Y` not in the range of `e`. Suppose that for every family `N x` of neighbourhoods of `y`
there is a convergent sequence `u` in `X` with `e (u (n + 1)) ∈ N (u n)` for every `n`. Then
`X × Y` is not normal: the graph of `e` and `X × {y}` are disjoint closed sets without disjoint
neighbourhoods. -/
theorem not_normalSpace_prod_of_forall_exists_tendsto {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] {e : X → Y} (he : Continuous e) {y : Y}
    (hy : ∀ x, e x ≠ y)
    (h : ∀ N : X → Set Y, (∀ x, N x ∈ 𝓝 y) →
      ∃ (u : ℕ → X) (z : X), Tendsto u atTop (𝓝 z) ∧ ∀ n, e (u (n + 1)) ∈ N (u n)) :
    ¬NormalSpace (X × Y) := by
  intro _
  have hA : IsClosed {p : X × Y | e p.1 = p.2} := isClosed_eq (he.comp continuous_fst)
    continuous_snd
  have hB : IsClosed {p : X × Y | p.2 = y} := isClosed_eq continuous_snd continuous_const
  have hAB : Disjoint {p : X × Y | e p.1 = p.2} {p : X × Y | p.2 = y} :=
    disjoint_left.2 fun p hpA hpB ↦ hy p.1 (hpA.trans hpB)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hAB
  obtain ⟨u, z, hu, huN⟩ := h (fun x ↦ (fun y' ↦ (x, y')) ⁻¹' V) fun x ↦
    (hV.preimage (continuous_const.prodMk continuous_id)).mem_nhds (hBV rfl)
  have ht : Tendsto (fun n ↦ (u n, e (u (n + 1)))) atTop (𝓝 (z, e z)) :=
    hu.prodMk_nhds ((he.tendsto z).comp (hu.comp (tendsto_add_atTop_nat 1)))
  obtain ⟨n, hn⟩ := (ht.eventually (hU.mem_nhds (hAU (show e z = e z from rfl)))).exists
  exact disjoint_left.1 hUV hn (huN n)

/-- In a nonempty linear order `W` with the order topology, every neighbourhood of `⊤` in
`WithTop W` contains all `j : W` above some `b : W`. -/
theorem exists_forall_lt_coe_mem_of_mem_nhds_top {W : Type*} [LinearOrder W]
    [TopologicalSpace W] [OrderTopology W] [Nonempty W] {N : Set (WithTop W)}
    (hN : N ∈ 𝓝 (⊤ : WithTop W)) : ∃ b : W, ∀ j : W, b < j → (j : WithTop W) ∈ N := by
  obtain ⟨a, ha, haN⟩ := nhds_top_basis.mem_iff.1 hN
  induction a with
  | top => exact absurd ha (lt_irrefl _)
  | coe b => exact ⟨b, fun j hj ↦ haN (WithTop.coe_lt_coe.2 hj)⟩

/-- **The plank `W × (W + 1)` is not normal.** Let `W` be a well order with the order topology,
without a greatest element, in which every countable set is bounded above (such as `ω₁`). Then
`W × WithTop W` is not normal: the diagonal and the top edge `W × {⊤}` cannot be separated. -/
theorem not_normalSpace_prod_withTop {W : Type*} [LinearOrder W] [TopologicalSpace W]
    [OrderTopology W] [WellFoundedLT W] [NoMaxOrder W] [Nonempty W]
    (hW : ∀ s : Set W, s.Countable → BddAbove s) : ¬NormalSpace (W × WithTop W) := by
  refine not_normalSpace_prod_of_forall_exists_tendsto WithTop.continuous_coe
    (y := ⊤) (fun _ ↦ WithTop.coe_ne_top) fun N hN ↦ ?_
  choose b hb using fun x ↦ exists_forall_lt_coe_mem_of_mem_nhds_top (hN x)
  choose f hf using fun x : W ↦ exists_gt (max x (b x))
  obtain ⟨x₀⟩ := (inferInstance : Nonempty W)
  let u : ℕ → W := fun n ↦ Nat.rec x₀ (fun _ d ↦ f d) n
  have hsucc (n : ℕ) : u (n + 1) = f (u n) := rfl
  have hu : StrictMono u := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hsucc n ▸ hf (u n))
  have hne : (upperBounds (range u)).Nonempty := hW _ (countable_range u)
  have hz : IsLUB (range u) (wellFounded_lt.min _ hne) :=
    ⟨wellFounded_lt.min_mem _ hne, fun _ hc ↦ not_lt.1 fun h ↦ wellFounded_lt.not_lt_min _ hc h⟩
  refine ⟨u, _, tendsto_atTop_isLUB hu.monotone hz, fun n ↦ ?_⟩
  rw [hsucc]
  exact hb (u n) _ ((le_max_right _ _).trans_lt (hf (u n)))

end TopologyByExample

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.RegularOpenAlgebra
section _Consolidated_021

/-!
# The complete Boolean algebra of regular open sets

For a topological space `X`, `RegOpen X` is the type of regular open subsets of `X`, the sets `U`
with `interior (closure U) = U`, ordered by inclusion. This file makes it a complete Boolean
algebra. Joins are regularized unions, `⨆ S = int (cl (⋃ S))`; meets are interiors of
intersections (binary meets are intersections); the complement of `U` is the interior of its
set-theoretic complement.

The order of `RegOpen X` is the order of the subtype `{U : Set X // interior (closure U) = U}`
(`RegOpen.subtypeOrderIso` is the identity), so the algebra may equally be presented as that
subtype of sets.

This is a standard fact, recalled in Xi–Shen–Zhao (arXiv:2608.00408, preprint, §2.3). Mathlib
provides a `BooleanAlgebra` instance on Heyting-regular elements of a Heyting
algebra, but not this complete Boolean algebra on the subtype of sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample

variable (X : Type*) [TopologicalSpace X]

/-- The regular open subsets of `X`: the sets equal to the interior of their closure. -/
def RegOpen : Type _ := {U : Set X // interior (closure U) = U}

variable {X}

namespace RegOpen

instance : PartialOrder (RegOpen X) := Subtype.partialOrder _

@[ext]
theorem ext {U V : RegOpen X} (h : U.val = V.val) : U = V := Subtype.ext h

theorem le_def {U V : RegOpen X} : U ≤ V ↔ U.val ⊆ V.val := Iff.rfl

theorem isOpen (U : RegOpen X) : IsOpen U.val := by
  rw [← U.property]; exact isOpen_interior

/-- The interior of the closure of a set is regular open. -/
theorem interior_closure_interior_closure (A : Set X) :
    interior (closure (interior (closure A))) = interior (closure A) := by
  refine subset_antisymm (interior_mono ?_) ?_
  · exact closure_minimal interior_subset isClosed_closure
  · exact isOpen_interior.subset_interior_iff.2 (subset_closure)

/-- The interior of a closed set is regular open. -/
theorem interior_closure_interior_of_isClosed {F : Set X} (hF : IsClosed F) :
    interior (closure (interior F)) = interior F := by
  refine subset_antisymm (interior_mono ?_) ?_
  · exact closure_minimal interior_subset hF
  · exact isOpen_interior.subset_interior_iff.2 subset_closure

/-- The regularization `int (cl A)` of a set `A`. -/
def reg (A : Set X) : RegOpen X := ⟨interior (closure A), interior_closure_interior_closure A⟩

@[simp] theorem reg_val (A : Set X) : (reg A).val = interior (closure A) := rfl

theorem subset_reg {A : Set X} (hA : IsOpen A) : A ⊆ (reg A).val :=
  hA.subset_interior_iff.2 subset_closure

theorem reg_le {A : Set X} {V : RegOpen X} (h : A ⊆ V.val) : reg A ≤ V := by
  change interior (closure A) ⊆ V.val
  rw [← V.property]; exact interior_mono (closure_mono h)

/-- For open `U`, `U ∩ int (cl A) ⊆ int (cl (U ∩ A))`. -/
theorem inter_interior_closure_subset {U : Set X} (hU : IsOpen U) (A : Set X) :
    U ∩ interior (closure A) ⊆ interior (closure (U ∩ A)) := by
  have h : U ∩ interior (closure A) ⊆ closure (U ∩ A) := fun x hx ↦
    IsOpen.inter_closure hU ⟨hx.1, interior_subset hx.2⟩
  exact (hU.inter isOpen_interior).subset_interior_iff.2 h

/-- The intersection of two regular open sets is regular open. -/
theorem inter_regular (U V : RegOpen X) :
    interior (closure (U.val ∩ V.val)) = U.val ∩ V.val := by
  refine subset_antisymm (subset_inter ?_ ?_) ((U.isOpen.inter V.isOpen).subset_interior_iff.2
    subset_closure)
  · conv_rhs => rw [← U.property]
    exact interior_mono (closure_mono inter_subset_left)
  · conv_rhs => rw [← V.property]
    exact interior_mono (closure_mono inter_subset_right)

/-- The interior of an intersection of regular open sets is regular open. -/
theorem interior_sInter_regular (S : Set (RegOpen X)) :
    interior (closure (interior (⋂ U ∈ S, U.val))) = interior (⋂ U ∈ S, U.val) := by
  refine subset_antisymm ?_ (isOpen_interior.subset_interior_iff.2 subset_closure)
  refine isOpen_interior.subset_interior_iff.2 (subset_iInter₂ fun U hU ↦ ?_)
  rw [← U.property]
  exact interior_mono (closure_mono (interior_subset.trans (biInter_subset_of_mem hU)))

/-- The complement of a regular open set `U`: the interior of `Uᶜ`. -/
def compl' (U : RegOpen X) : RegOpen X :=
  ⟨interior U.valᶜ, interior_closure_interior_of_isClosed U.isOpen.isClosed_compl⟩

instance : CompleteBooleanAlgebra (RegOpen X) where
  sup U V := reg (U.val ∪ V.val)
  le_sup_left U V := subset_union_left.trans (subset_reg (U.isOpen.union V.isOpen))
  le_sup_right U V := subset_union_right.trans (subset_reg (U.isOpen.union V.isOpen))
  sup_le U V W hU hV := reg_le (union_subset hU hV)
  inf U V := ⟨U.val ∩ V.val, inter_regular U V⟩
  inf_le_left U V := inter_subset_left
  inf_le_right U V := inter_subset_right
  le_inf U V W hV hW := subset_inter hV hW
  le_sup_inf U V W := by
    -- distributivity: `(U ⊔ V) ⊓ (U ⊔ W) ≤ U ⊔ (V ⊓ W)`
    change interior (closure (U.val ∪ V.val)) ∩ interior (closure (U.val ∪ W.val)) ⊆
      interior (closure (U.val ∪ V.val ∩ W.val))
    have h1 := inter_interior_closure_subset (isOpen_interior (s := closure (U.val ∪ V.val)))
      (U.val ∪ W.val)
    refine h1.trans (interior_mono ?_)
    refine closure_minimal ?_ isClosed_closure
    rintro x ⟨hx1, hx2 | hx2⟩
    · exact subset_closure (Or.inl hx2)
    · -- `x ∈ int (cl (U ∪ V)) ∩ W`
      have hW : IsOpen W.val := W.isOpen
      have h2 : W.val ∩ closure (U.val ∪ V.val) ⊆ closure (W.val ∩ (U.val ∪ V.val)) :=
        IsOpen.inter_closure hW
      have h3 : closure (W.val ∩ (U.val ∪ V.val)) ⊆ closure (U.val ∪ V.val ∩ W.val) :=
        closure_mono (by
          rintro y ⟨hyW, hyU | hyV⟩
          · exact Or.inl hyU
          · exact Or.inr ⟨hyV, hyW⟩)
      exact h3 (h2 ⟨hx2, interior_subset hx1⟩)
  sSup S := reg (⋃ U ∈ S, U.val)
  isLUB_sSup S := ⟨fun U hU ↦ (subset_biUnion_of_mem (u := fun V : RegOpen X ↦ V.val) hU).trans
      (subset_reg (isOpen_biUnion fun V _ ↦ V.isOpen)),
    fun W h ↦ reg_le (iUnion₂_subset h)⟩
  sInf S := ⟨interior (⋂ U ∈ S, U.val), interior_sInter_regular S⟩
  isGLB_sInf S := ⟨fun U hU ↦ interior_subset.trans (biInter_subset_of_mem hU),
    fun W h ↦ W.isOpen.subset_interior_iff.2 (subset_iInter₂ h)⟩
  top := ⟨univ, by simp⟩
  bot := ⟨∅, by simp⟩
  le_top U := subset_univ _
  bot_le U := empty_subset _
  compl := compl'
  inf_compl_le_bot U := by
    change U.val ∩ interior U.valᶜ ⊆ ∅
    rintro x ⟨hx, hx'⟩
    exact interior_subset hx' hx
  top_le_sup_compl U := by
    change univ ⊆ interior (closure (U.val ∪ interior U.valᶜ))
    have : closure (U.val ∪ interior U.valᶜ) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      rw [closure_union]
      by_cases hx : x ∈ closure U.val
      · exact Or.inl hx
      · refine Or.inr (subset_closure ?_)
        rw [← compl_compl (interior U.valᶜ), ← closure_compl, compl_compl]
        exact hx
    rw [this, interior_univ]

@[simp] theorem val_inf (U V : RegOpen X) : (U ⊓ V).val = U.val ∩ V.val := rfl

@[simp] theorem val_sup (U V : RegOpen X) :
    (U ⊔ V).val = interior (closure (U.val ∪ V.val)) := rfl

@[simp] theorem val_compl (U : RegOpen X) : Uᶜ.val = interior U.valᶜ := rfl

@[simp] theorem val_bot : (⊥ : RegOpen X).val = ∅ := rfl

@[simp] theorem val_top : (⊤ : RegOpen X).val = univ := rfl

theorem val_sSup (S : Set (RegOpen X)) :
    (sSup S).val = interior (closure (⋃ U ∈ S, U.val)) := rfl

theorem val_sInf (S : Set (RegOpen X)) : (sInf S).val = interior (⋂ U ∈ S, U.val) := rfl

theorem eq_bot_iff' {U : RegOpen X} : U = ⊥ ↔ U.val = ∅ :=
  ⟨fun h ↦ h ▸ rfl, fun h ↦ ext h⟩

/-- The identity order isomorphism between the subtype of regular open sets (with its subtype
order) and `RegOpen X`. -/
def subtypeOrderIso : {U : Set X // interior (closure U) = U} ≃o RegOpen X where
  toEquiv := Equiv.refl _
  map_rel_iff' := Iff.rfl

end RegOpen

end TopologyByExample

end
end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.RegularSigmaBasis
section _Consolidated_022

/-!
# Regular spaces with sigma-locally finite bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A regular space with a sigma-locally finite base is countably paracompact. -/
theorem countablyParacompactSpace_of_regularSpace_of_sigmaLocallyFiniteBase
    {X : Type*} [TopologicalSpace X] [RegularSpace X] [SigmaLocallyFiniteBase X] :
    CountablyParacompactSpace X := by
  obtain ⟨B, hB, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hFc hFa hF
  let K (n j : ℕ) : Set X := ⋃ b : {b : B j // closure (b : Set X) ⊆ (F n)ᶜ},
    closure (b.val : Set X)
  have hKc (n j : ℕ) : IsClosed (K n j) :=
    ((hlf j).closure.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  let G (n : ℕ) : Set X := (⋃ j ∈ Iic n, K n j)ᶜ
  refine ⟨G, fun n ↦ ((finite_Iic n).isClosed_biUnion fun j _ ↦ hKc n j).isOpen_compl,
    ?_, ?_⟩
  · intro n x hx hmem
    obtain ⟨j, _, h⟩ := mem_iUnion₂.1 hmem
    obtain ⟨b, hb⟩ := mem_iUnion.1 h
    exact (b.property hb) hx
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hex : ∃ n, x ∉ F n := by
      by_contra! hall
      exact (show x ∉ ⋂ n, F n by rw [hF]; exact notMem_empty _) (mem_iInter.2 hall)
    obtain ⟨n, hn⟩ := hex
    obtain ⟨b, hb, hxb, hbF⟩ := hB.exists_closure_subset ((hFc n).isOpen_compl.mem_nhds hn)
    obtain ⟨j, hj⟩ := mem_iUnion.1 hb
    let m := max n j
    have hsub : b ⊆ (G m)ᶜ := by
      intro y hy
      apply not_not_intro
      refine mem_iUnion₂.2 ⟨j, le_max_right n j, mem_iUnion.2 ⟨⟨⟨b, hj⟩, ?_⟩, subset_closure hy⟩⟩
      exact hbF.trans (compl_subset_compl.2 (hFa (le_max_left n j)))
    exact (closure_minimal (subset_compl_comm.1 hsub) (hB.isOpen hb).isClosed_compl
      (mem_iInter.1 hx m)) hxb

end TopologyByExample

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.SeparationAndHomogeneity
section _Consolidated_023

/-!
# Dowker spaces and homogeneity

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- A topological space `X` is a *Dowker space* if it is normal and `T₁`, yet fails to be
countably paracompact (equivalently, `X × I` is not normal). -/
def IsDowkerSpace (X : Type u) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧ ¬ CountablyParacompactSpace X

/-- A topological space `X` is *homogeneous* if for all `x, y : X` there exists a
self-homeomorphism sending `x` to `y`. -/
def IsHomogeneousSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x y : X, ∃ h : X ≃ₜ X, h x = y

end TopologyByExample.OpenProblems

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.SeparationQuotient
section _Consolidated_024

/-!
# The separation quotient

The separation quotient `SeparationQuotient X` (the T₀ or Kolmogorov quotient) identifies points
of `X` that have the same neighbourhoods. The quotient map `SeparationQuotient.mk` is continuous,
open, closed and surjective, and inducing, so many properties pass from `X` to the quotient, and
some back. This file collects those the content needs and that Mathlib lacks.

## Main statements

* `SeparationQuotient.instFirstCountableTopology`, `SeparationQuotient.instSeparableSpace`,
  `SeparationQuotient.instCountablyCompactSpace`: first countability, separability and countable
  compactness pass to the separation quotient.
* `SeparationQuotient.compactSpace_iff`: `CompactSpace (SeparationQuotient X) ↔ CompactSpace X`.
* `SeparationQuotient.normalSpace_iff`: `NormalSpace (SeparationQuotient X) ↔ NormalSpace X`.
  Mathlib proves that the quotient of a normal space is normal. For the converse, a closed set `s`
  of `X` is saturated (`mk ⁻¹' (mk '' s) = s`) and the quotient map is closed, so disjoint closed
  sets of `X` have disjoint closed images; their neighbourhood filters in the quotient are
  disjoint, and pulling back along `mk` gives the neighbourhood filters of the original sets
  (`SeparationQuotient.comap_mk_nhdsSet`).
* `TopologyByExample.not_compactSpace_of_not_normalSpace`: a regular space that is not normal is
  not compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace SeparationQuotient

variable {X : Type*} [TopologicalSpace X]

/-- The separation quotient of a first countable space is first countable. -/
instance instFirstCountableTopology [FirstCountableTopology X] :
    FirstCountableTopology (SeparationQuotient X) :=
  ⟨surjective_mk.forall.2 fun x ↦ by rw [← map_mk_nhds]; infer_instance⟩

/-- The separation quotient of a separable space is separable. -/
instance instSeparableSpace [SeparableSpace X] : SeparableSpace (SeparationQuotient X) :=
  surjective_mk.denseRange.separableSpace continuous_mk

/-- The separation quotient of a countably compact space is countably compact. -/
instance instCountablyCompactSpace [CountablyCompactSpace X] :
    CountablyCompactSpace (SeparationQuotient X) :=
  ⟨by simpa [range_mk] using
    (CountablyCompactSpace.isCountablyCompact_univ (E := X)).image continuous_mk⟩

/-- A space is compact if and only if its separation quotient is compact. -/
theorem compactSpace_iff : CompactSpace (SeparationQuotient X) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ ⟨?_⟩, fun _ ↦ ⟨?_⟩⟩
  · rw [isInducing_mk.isCompact_iff, Set.image_univ, range_mk]
    exact isCompact_univ
  · simpa [range_mk] using (isCompact_univ (X := X)).image continuous_mk

/-- The separation quotient of a compact space is compact. -/
instance instCompactSpace [CompactSpace X] : CompactSpace (SeparationQuotient X) :=
  compactSpace_iff.2 ‹_›

/-- A space is normal if and only if its separation quotient is normal. -/
theorem normalSpace_iff : NormalSpace (SeparationQuotient X) ↔ NormalSpace X := by
  refine ⟨fun _ ↦ ⟨fun s t hs ht hd ↦ separatedNhds_iff_disjoint.2 ?_⟩, fun _ ↦ inferInstance⟩
  have hd' : Disjoint (mk '' s) (mk '' t) := by
    rw [← Set.disjoint_preimage_iff surjective_mk, preimage_image_mk_closed hs,
      preimage_image_mk_closed ht]
    exact hd
  have := disjoint_nhdsSet_nhdsSet (isClosedMap_mk s hs) (isClosedMap_mk t ht) hd'
  rw [← Filter.disjoint_comap_iff surjective_mk, comap_mk_nhdsSet, comap_mk_nhdsSet,
    preimage_image_mk_closed hs, preimage_image_mk_closed ht] at this
  exact this

end SeparationQuotient

namespace TopologyByExample

/-- A regular space that is not normal is not compact: a compact space is Lindelöf, and a regular
Lindelöf space is normal. -/
theorem not_compactSpace_of_not_normalSpace {X : Type*} [TopologicalSpace X] [RegularSpace X]
    (h : ¬NormalSpace X) : ¬CompactSpace X := fun _ ↦ h inferInstance

end TopologyByExample

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.SeparationQuotientProduct
section _Consolidated_025

/-!
# Separation quotients of products, and splitting off an indiscrete factor

* `SeparationQuotient.nonempty_homeomorph_prod_of_equiv`,
  `SeparationQuotient.nonempty_homeomorph_prod_of_lift_mk_eq`: a space all of whose
  inseparability classes have the cardinality of an indiscrete space `K` is homeomorphic to
  `SeparationQuotient X × K`;
* `SeparationQuotient.piHomeomorph`, `SeparationQuotient.prodHomeomorph`: the separation quotient
  of a product is the product of the separation quotients;
* `SeparationQuotient.connectedSpace_iff`, `SeparationQuotient.preconnectedSpace_iff`: the
  separation quotient is (pre)connected if and only if the space is; the separation quotient of a
  finite space is finite (`SeparationQuotient.instFinite`), and it is always T₀;
* `SeparationQuotient.homeomorphOfT0Space`: a T₀ space is homeomorphic to its separation
  quotient.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace SeparationQuotient

universe u v w

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

section Indiscrete

variable {K : Type w} [TopologicalSpace K] [IndiscreteTopology K]

/-- If every inseparability class of `X` is equivalent, as a type, to an indiscrete space `K`,
then `X` is homeomorphic to `SeparationQuotient X × K`, by a homeomorphism whose first
component is `SeparationQuotient.mk`. -/
theorem exists_homeomorph_prod_of_equiv (h : ∀ x : X, Nonempty ({y // Inseparable x y} ≃ K)) :
    ∃ e : X ≃ₜ SeparationQuotient X × K, ∀ x, (e x).1 = mk x := by
  have hc : ∀ c : SeparationQuotient X, Nonempty ({y : X // mk y = c} ≃ K) := by
    intro c
    obtain ⟨x, rfl⟩ := surjective_mk c
    obtain ⟨e⟩ := h x
    exact ⟨(Equiv.subtypeEquivRight fun y => by rw [mk_eq_mk]; exact
      ⟨Inseparable.symm, Inseparable.symm⟩).trans e⟩
  let f : X ≃ SeparationQuotient X × K :=
    (Equiv.sigmaFiberEquiv mk).symm.trans
      ((Equiv.sigmaCongrRight fun c => (hc c).some).trans (Equiv.sigmaEquivProd _ _))
  have hf1 : ∀ x, (f x).1 = mk x := fun x => rfl
  have hfc : Continuous f :=
    continuous_prodMk.2 ⟨continuous_mk.congr fun x => (hf1 x).symm,
      continuous_of_indiscreteTopology⟩
  have hfi : IsInducing f :=
    IsInducing.of_comp hfc continuous_fst (by
      have : Prod.fst ∘ f = mk := funext hf1
      rw [this]
      exact isInducing_mk)
  exact ⟨f.toHomeomorphOfIsInducing hfi, hf1⟩

/-- If every inseparability class of `X` is equivalent, as a type, to an indiscrete space `K`,
then `X` is homeomorphic to `SeparationQuotient X × K`. -/
theorem nonempty_homeomorph_prod_of_equiv (h : ∀ x : X, Nonempty ({y // Inseparable x y} ≃ K)) :
    Nonempty (X ≃ₜ SeparationQuotient X × K) :=
  let ⟨e, _⟩ := exists_homeomorph_prod_of_equiv h
  ⟨e⟩

/-- If every inseparability class of `X` has the cardinality of an indiscrete space `K`, then
`X` is homeomorphic to `SeparationQuotient X × K`. -/
theorem nonempty_homeomorph_prod_of_lift_mk_eq
    (h : ∀ x : X, Cardinal.lift.{w} (Cardinal.mk {y // Inseparable x y}) =
      Cardinal.lift.{u} (Cardinal.mk K)) :
    Nonempty (X ≃ₜ SeparationQuotient X × K) :=
  nonempty_homeomorph_prod_of_equiv fun x => Cardinal.lift_mk_eq'.1 (h x)

end Indiscrete

section Pi

variable {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]

/-- The canonical map from the separation quotient of a product to the product of the
separation quotients. -/
def piMap : SeparationQuotient (∀ i, A i) → ∀ i, SeparationQuotient (A i) :=
  lift (fun x i => mk (x i)) fun _ _ h => funext fun i => mk_eq_mk.2 (inseparable_pi.1 h i)

/-- `piMap` sends the class of `x` to the family of classes of its coordinates. -/
@[simp]
theorem piMap_mk (x : ∀ i, A i) : piMap (mk x) = fun i => mk (x i) := rfl

/-- `piMap` is continuous. -/
theorem continuous_piMap : Continuous (piMap : SeparationQuotient (∀ i, A i) → _) :=
  continuous_lift (continuous_pi fun i => continuous_mk.comp (continuous_apply i))

/-- `piMap` is a bijection: points of a product are inseparable iff their coordinates are. -/
theorem piMap_bijective : Bijective (piMap : SeparationQuotient (∀ i, A i) → _) := by
  refine ⟨fun a b hab => ?_, fun y => ?_⟩
  · obtain ⟨x, rfl⟩ := surjective_mk a
    obtain ⟨z, rfl⟩ := surjective_mk b
    exact mk_eq_mk.2 <| inseparable_pi.2 fun i => mk_eq_mk.1 (congrFun hab i)
  · choose x hx using fun i => surjective_mk (y i)
    exact ⟨mk x, funext hx⟩

/-- `piMap` is an open map. -/
theorem isOpenMap_piMap : IsOpenMap (piMap : SeparationQuotient (∀ i, A i) → _) :=
  IsOpenMap.of_comp continuous_mk surjective_mk
    (IsOpenMap.piMap (fun _ => isOpenMap_mk) (.of_forall fun _ => surjective_mk))

/-- The separation quotient of a product is homeomorphic to the product of the separation
quotients. -/
def piHomeomorph : SeparationQuotient (∀ i, A i) ≃ₜ ∀ i, SeparationQuotient (A i) :=
  (Equiv.ofBijective _ piMap_bijective).toHomeomorphOfContinuousOpen continuous_piMap
    isOpenMap_piMap

/-- `piHomeomorph` sends the class of `x` to the family of classes of its coordinates. -/
@[simp]
theorem piHomeomorph_mk (x : ∀ i, A i) : piHomeomorph (mk x) = fun i => mk (x i) := rfl

end Pi

section Prod

/-- The canonical map from the separation quotient of a binary product to the product of the
separation quotients. -/
def prodMap : SeparationQuotient (X × Y) → SeparationQuotient X × SeparationQuotient Y :=
  lift (fun x => (mk x.1, mk x.2)) fun _ _ h =>
    Prod.ext (mk_eq_mk.2 (h.map continuous_fst)) (mk_eq_mk.2 (h.map continuous_snd))

/-- `prodMap` sends the class of `x` to the pair of classes of its coordinates. -/
@[simp]
theorem prodMap_mk (x : X × Y) : prodMap (mk x) = (mk x.1, mk x.2) := rfl

/-- `prodMap` is continuous. -/
theorem continuous_prodMap : Continuous (prodMap : SeparationQuotient (X × Y) → _) :=
  continuous_lift <|
    (continuous_mk.comp continuous_fst).prodMk (continuous_mk.comp continuous_snd)

/-- `prodMap` is a bijection. -/
theorem prodMap_bijective : Bijective (prodMap : SeparationQuotient (X × Y) → _) := by
  refine ⟨fun a b hab => ?_, fun y => ?_⟩
  · obtain ⟨x, rfl⟩ := surjective_mk a
    obtain ⟨z, rfl⟩ := surjective_mk b
    simp only [prodMap_mk, Prod.mk.injEq, mk_eq_mk] at hab
    exact mk_eq_mk.2 (hab.1.prod hab.2)
  · obtain ⟨x, hx⟩ := surjective_mk y.1
    obtain ⟨z, hz⟩ := surjective_mk y.2
    exact ⟨mk (x, z), Prod.ext hx hz⟩

/-- `prodMap` is an open map. -/
theorem isOpenMap_prodMap : IsOpenMap (prodMap : SeparationQuotient (X × Y) → _) :=
  IsOpenMap.of_comp continuous_mk surjective_mk (isOpenMap_mk.prodMap isOpenMap_mk)

/-- The separation quotient of a binary product is homeomorphic to the product of the separation
quotients. -/
def prodHomeomorph :
    SeparationQuotient (X × Y) ≃ₜ SeparationQuotient X × SeparationQuotient Y :=
  (Equiv.ofBijective _ prodMap_bijective).toHomeomorphOfContinuousOpen continuous_prodMap
    isOpenMap_prodMap

/-- `prodHomeomorph` sends the class of `x` to the pair of classes of its coordinates. -/
@[simp]
theorem prodHomeomorph_mk (x : X × Y) : prodHomeomorph (mk x) = (mk x.1, mk x.2) := rfl

end Prod

section Connected

/-- The separation quotient of a space is preconnected if and only if the space is. -/
theorem preconnectedSpace_iff :
    PreconnectedSpace (SeparationQuotient X) ↔ PreconnectedSpace X := by
  rw [preconnectedSpace_iff_univ, preconnectedSpace_iff_univ, ← range_mk, ← image_univ,
    isInducing_mk.isPreconnected_image]

/-- The separation quotient of a space is connected if and only if the space is. -/
theorem connectedSpace_iff : ConnectedSpace (SeparationQuotient X) ↔ ConnectedSpace X := by
  refine ⟨fun h => ?_, fun _ => surjective_mk.connectedSpace continuous_mk⟩
  obtain ⟨c⟩ := h.toNonempty
  obtain ⟨x, -⟩ := surjective_mk c
  exact { toPreconnectedSpace := preconnectedSpace_iff.1 h.toPreconnectedSpace
          toNonempty := ⟨x⟩ }

/-- The separation quotient of a connected space is connected. -/
instance instConnectedSpace [ConnectedSpace X] : ConnectedSpace (SeparationQuotient X) :=
  connectedSpace_iff.2 ‹_›

/-- The separation quotient of a finite space is finite. -/
instance instFinite [Finite X] : Finite (SeparationQuotient X) :=
  Finite.of_surjective _ surjective_mk

end Connected

/-- A T₀ space is homeomorphic to its separation quotient, by `SeparationQuotient.mk`. -/
def homeomorphOfT0Space [T0Space X] : X ≃ₜ SeparationQuotient X :=
  (Equiv.ofBijective mk ⟨fun _ _ h => (mk_eq_mk.1 h).eq, surjective_mk⟩)
    |>.toHomeomorphOfContinuousOpen continuous_mk isOpenMap_mk

/-- `homeomorphOfT0Space` is `SeparationQuotient.mk`. -/
@[simp]
theorem homeomorphOfT0Space_apply [T0Space X] (x : X) : homeomorphOfT0Space x = mk x := rfl

end SeparationQuotient

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.SeparationQuotientWeight
section _Consolidated_026

/-!
# Weight of the separation quotient

A base of the separation quotient pulls back to a base of the space of no greater cardinality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set TopologicalSpace Cardinal

namespace SeparationQuotient

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A base of the separation quotient pulls back to a base of the space, so a bound on the
weight of the quotient is a bound on the weight of the space. -/
theorem weightAtMostContinuum_of_weightAtMostContinuum
    [h : TopologyByExample.WeightAtMostContinuum (SeparationQuotient X)] :
    TopologyByExample.WeightAtMostContinuum X := by
  obtain ⟨B, hB, hc⟩ := h.out
  exact ⟨⟨preimage mk '' B, isInducing_mk.isTopologicalBasis hB, mk_image_le.trans hc⟩⟩

end SeparationQuotient

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.SubmetrizableCountablyParacompactRegular
section _Consolidated_027

/-!
# Countably paracompact submetrizable spaces are regular

Let `x` lie in an open set `U`, and let `d` be a metric inducing a coarser topology. The open
set `U` and the complements of the closed `d`-balls of radius `1 / (n + 1)` about `x` form a
countable open cover. Take a locally finite open refinement. The closures of its members that are
not contained in `U` miss `x`, and their union is closed by local finiteness; the union of these
members is an open set containing the complement of `U`, so its complement is a closed
neighbourhood of `x` inside `U`.

The results are in the namespace `TopologyByExample.SubmetrizableCountablyParacompactRegular`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.SubmetrizableCountablyParacompactRegular

/-- In a metrizable space every point has a countable family of open sets, each with a
neighbourhood of the point disjoint from it, covering the complement of the point. -/
theorem exists_open_cover_compl_singleton {X : Type*} (t : TopologicalSpace X)
    (ht : @MetrizableSpace X t) (x : X) : ∃ O : ℕ → Set X, (∀ n, IsOpen[t] (O n)) ∧
      (∀ n, ∃ V, IsOpen[t] V ∧ x ∈ V ∧ Disjoint V (O n)) ∧ ⋃ n, O n = {x}ᶜ := by
  let := metrizableSpaceMetric X
  refine ⟨fun n ↦ (closedBall x (1 / ((n : ℝ) + 1)))ᶜ, fun n ↦ isClosed_closedBall.isOpen_compl,
    fun n ↦ ⟨ball x (1 / ((n : ℝ) + 1)), isOpen_ball, mem_ball_self (by positivity),
      disjoint_compl_right.mono_left ball_subset_closedBall⟩, ?_⟩
  ext y
  simp only [mem_iUnion, mem_compl_iff, mem_closedBall, not_le, mem_singleton_iff]
  constructor
  · rintro ⟨n, hn⟩ rfl
    simp at hn
    linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity]
  · intro hy
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.2 hy)
    exact ⟨n, hn⟩

/-- In a submetrizable space every point has a countable family of open sets, each with a
neighbourhood of the point disjoint from it, covering the complement of the point. -/
theorem exists_open_cover_compl_singleton_of_submetrizable {X : Type*} [τ : TopologicalSpace X]
    [SubmetrizableSpace X] (x : X) : ∃ O : ℕ → Set X, (∀ n, IsOpen[τ] (O n)) ∧
      (∀ n, ∃ V, IsOpen[τ] V ∧ x ∈ V ∧ Disjoint V (O n)) ∧ ⋃ n, O n = {x}ᶜ := by
  obtain ⟨t, hle, ht⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
  obtain ⟨O, hOo, hOV, hOU⟩ := exists_open_cover_compl_singleton t ht x
  refine ⟨O, fun n ↦ hle _ (hOo n), fun n ↦ ?_, hOU⟩
  obtain ⟨V, hVo, hxV, hVd⟩ := hOV n
  exact ⟨V, hle _ hVo, hxV, hVd⟩

/-- A countably paracompact submetrizable space is regular. -/
theorem regularSpace_of_countablyParacompact_of_submetrizable {X : Type*}
    [τ : TopologicalSpace X] [CountablyParacompactSpace X] [SubmetrizableSpace X] :
    RegularSpace X := by
  classical
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
  obtain ⟨O, hOo', hOV, hOU⟩ := exists_open_cover_compl_singleton_of_submetrizable x
  have hOV' : ∀ n, x ∉ closure (O n) := by
    intro n hx
    obtain ⟨V, hVo, hxV, hVd⟩ := hOV n
    obtain ⟨y, hyV, hyO⟩ := mem_closure_iff.1 hx V hVo hxV
    exact hVd.ne_of_mem hyV hyO rfl
  let C : Set (Set X) := insert U (range O)
  have hCc : C.Countable := (countable_range O).insert U
  have hCo : ∀ c ∈ C, IsOpen c := by
    rintro c (rfl | ⟨n, rfl⟩)
    exacts [hUo, hOo' n]
  have hCu : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y = x
    · exact ⟨U, mem_insert _ _, hy ▸ hxU⟩
    · have : y ∈ ⋃ n, O n := by rw [hOU]; exact hy
      obtain ⟨n, hn⟩ := mem_iUnion.1 this
      exact ⟨O n, mem_insert_of_mem _ ⟨n, rfl⟩, hn⟩
  obtain ⟨V, hVo, hVu, hVlf, hVr⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement C hCc hCo hCu
  let g : V → Set X := fun v ↦ if (v : Set X) ⊆ U then ∅ else closure v
  let w : V → Set X := fun v ↦ if (v : Set X) ⊆ U then ∅ else v
  have hglf : LocallyFinite g := hVlf.closure.subset fun v ↦ by
    simp only [g]; split_ifs <;> simp
  have hgc : IsClosed (⋃ v, g v) := hglf.isClosed_iUnion fun v ↦ by
    simp only [g]; split_ifs
    exacts [isClosed_empty, isClosed_closure]
  have hxg : x ∉ ⋃ v, g v := by
    simp only [mem_iUnion, not_exists]
    intro v hv
    simp only [g] at hv
    split_ifs at hv with hvU
    · exact hv
    · obtain ⟨c, hc, hvc⟩ := hVr v v.property
      rcases hc with rfl | ⟨n, rfl⟩
      · exact hvU hvc
      · exact hOV' n (closure_mono hvc hv)
  have hwo : IsOpen (⋃ v, w v) := isOpen_iUnion fun v ↦ by
    simp only [w]; split_ifs
    exacts [isOpen_empty, hVo v v.property]
  have hwg : (⋃ v, w v) ⊆ ⋃ v, g v := iUnion_mono fun v ↦ by
    simp only [w, g]; split_ifs
    exacts [subset_rfl, subset_closure]
  have hUw : Uᶜ ⊆ ⋃ v, w v := by
    intro y hy
    have : y ∈ ⋃₀ V := hVu ▸ mem_univ y
    obtain ⟨v, hv, hyv⟩ := this
    refine mem_iUnion.2 ⟨⟨v, hv⟩, ?_⟩
    simp only [w]
    split_ifs with h
    · exact hy (h hyv)
    · exact hyv
  refine ⟨(⋃ v, w v)ᶜ, ?_, hwo.isClosed_compl, ?_⟩
  · exact Filter.mem_of_superset (hgc.isOpen_compl.mem_nhds hxg) (compl_subset_compl.2 hwg)
  · exact (compl_subset_comm.1 hUw).trans hUs

end TopologyByExample.SubmetrizableCountablyParacompactRegular

end

end _Consolidated_027
