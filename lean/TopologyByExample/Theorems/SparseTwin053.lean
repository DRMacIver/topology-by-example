/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Basic
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# `TopologyByExample.Theorems.SparseTwin053`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompletelyMetrizableUnion
section _Consolidated_001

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
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountablyInfinite
section _Consolidated_002

/-!
# Countably infinite spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

variable {X Y : Type*}

/-- A set has cardinality aleph-null precisely when it is countable and not finite. -/
theorem cardinalityAleph0_iff_countable_not_finite :
    #X = ℵ₀ ↔ Countable X ∧ ¬ Finite X := by
  rw [le_antisymm_iff, mk_le_aleph0_iff, ← mk_lt_aleph0_iff, not_lt]

/-- A countably infinite set is countable. -/
theorem countable_of_cardinalityAleph0 (h : #X = ℵ₀) : Countable X :=
  (cardinalityAleph0_iff_countable_not_finite.mp h).1

/-- A countably infinite set cannot be finite. -/
theorem not_finite_of_cardinalityAleph0 (h : #X = ℵ₀) : ¬ Finite X :=
  (cardinalityAleph0_iff_countable_not_finite.mp h).2

/-- An infinite countable set has cardinality aleph-null. -/
theorem cardinalityAleph0_of_countable_not_finite [Countable X] (h : ¬ Finite X) : #X = ℵ₀ :=
  cardinalityAleph0_iff_countable_not_finite.mpr ⟨inferInstance, h⟩

/-- Countable infinity is invariant under homeomorphism. -/
theorem Homeomorph.cardinalityAleph0_iff [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X = ℵ₀ ↔ #Y = ℵ₀ := by
  rw [cardinalityAleph0_iff_countable_not_finite, cardinalityAleph0_iff_countable_not_finite,
    Homeomorph.countable_iff e, Homeomorph.finite_iff e]

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.PropertyCombinations
section _Consolidated_003

/-!
# Standard combinations of separation and covering properties

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PropertyCombinations

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace RegularHausdorff

/-- Being regular Hausdorff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (RegularSpace X ∧ T2Space X) ↔
      (RegularSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.regularSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being regular Hausdorff. -/
theorem intro [RegularSpace X] [T2Space X] :
    RegularSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is regular Hausdorff is regular. -/
theorem toRegular (h : RegularSpace X ∧ T2Space X) :
    RegularSpace X := h.1

/-- A space that is regular Hausdorff is Hausdorff. -/
theorem toT2 (h : RegularSpace X ∧ T2Space X) :
    T2Space X := h.2

end RegularHausdorff

namespace Tychonoff

/-- Being Tychonoff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompletelyRegularSpace X ∧ T2Space X) ↔
      (CompletelyRegularSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.completelyRegularSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being Tychonoff. -/
theorem intro [CompletelyRegularSpace X] [T2Space X] :
    CompletelyRegularSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is Tychonoff is completely regular. -/
theorem toCompletelyRegular (h : CompletelyRegularSpace X ∧ T2Space X) :
    CompletelyRegularSpace X := h.1

/-- A space that is Tychonoff is Hausdorff. -/
theorem toT2 (h : CompletelyRegularSpace X ∧ T2Space X) :
    T2Space X := h.2

end Tychonoff

namespace NormalHausdorff

/-- Being normal Hausdorff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (NormalSpace X ∧ T2Space X) ↔
      (NormalSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.normalSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being normal Hausdorff. -/
theorem intro [NormalSpace X] [T2Space X] :
    NormalSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is normal Hausdorff is normal. -/
theorem toNormal (h : NormalSpace X ∧ T2Space X) :
    NormalSpace X := h.1

/-- A space that is normal Hausdorff is Hausdorff. -/
theorem toT2 (h : NormalSpace X ∧ T2Space X) :
    T2Space X := h.2

end NormalHausdorff

namespace CompletelyNormalHausdorff

/-- Being completely normal Hausdorff is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompletelyNormalSpace X ∧ T2Space X) ↔
      (CompletelyNormalSpace Y ∧ T2Space Y) := by
  rw [Homeomorph.completelyNormalSpace_iff e,
    Homeomorph.t2Space_iff e]

/-- The defining conditions for being completely normal Hausdorff. -/
theorem intro [CompletelyNormalSpace X] [T2Space X] :
    CompletelyNormalSpace X ∧ T2Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is completely normal Hausdorff is completely normal. -/
theorem toCompletelyNormal (h : CompletelyNormalSpace X ∧ T2Space X) :
    CompletelyNormalSpace X := h.1

/-- A space that is completely normal Hausdorff is Hausdorff. -/
theorem toT2 (h : CompletelyNormalSpace X ∧ T2Space X) :
    T2Space X := h.2

end CompletelyNormalHausdorff

namespace PerfectlyNormalT1

/-- Being perfectly normal T₁ is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (PerfectlyNormalSpace X ∧ T1Space X) ↔
      (PerfectlyNormalSpace Y ∧ T1Space Y) := by
  rw [Homeomorph.perfectlyNormalSpace_iff e,
    Homeomorph.t1Space_iff e]

/-- The defining conditions for being perfectly normal T₁. -/
theorem intro [PerfectlyNormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X ∧ T1Space X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is perfectly normal T₁ is perfectly normal. -/
theorem toPerfectlyNormal (h : PerfectlyNormalSpace X ∧ T1Space X) :
    PerfectlyNormalSpace X := h.1

/-- A space that is perfectly normal T₁ is T₁. -/
theorem toT1 (h : PerfectlyNormalSpace X ∧ T1Space X) :
    T1Space X := h.2

end PerfectlyNormalT1

namespace Polish

/-- Being Polish is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) ↔
      (TopologicalSpace.SeparableSpace Y ∧ TopologicalSpace.IsCompletelyMetrizableSpace Y) := by
  rw [Homeomorph.separableSpace_iff e,
    Homeomorph.isCompletelyMetrizableSpace_iff e]

/-- The defining conditions for being Polish. -/
theorem intro [TopologicalSpace.SeparableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
  ⟨inferInstance, inferInstance⟩

/-- A space that is Polish is separable. -/
theorem toSeparable
    (h : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.SeparableSpace X := h.1

/-- A space that is Polish is completely metrizable. -/
theorem toCompletelyMetrizable
    (h : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X := h.2

end Polish

namespace Stonean

/-- Being Stonean is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) ↔
      (CompactSpace Y ∧ T2Space Y ∧ ExtremallyDisconnected Y) := by
  rw [Homeomorph.compactSpace_iff e,
    Homeomorph.t2Space_iff e,
    Homeomorph.extremallyDisconnected_iff e]

/-- The defining conditions for being Stonean. -/
theorem intro [CompactSpace X] [T2Space X] [ExtremallyDisconnected X] :
    CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- A space that is Stonean is compact. -/
theorem toCompact (h : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    CompactSpace X := h.1

/-- A space that is Stonean is Hausdorff. -/
theorem toT2 (h : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    T2Space X := h.2.1

/-- A space that is Stonean is extremally disconnected. -/
theorem toExtremallyDisconnected (h : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ExtremallyDisconnected X := h.2.2

end Stonean

namespace ContinuumSpace

/-- Being a continuum is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) ↔
      (CompactSpace Y ∧ T2Space Y ∧ PreconnectedSpace Y) := by
  rw [Homeomorph.compactSpace_iff e,
    Homeomorph.t2Space_iff e,
    Homeomorph.preconnectedSpace_iff e]

/-- The defining conditions for being a continuum. -/
theorem intro [CompactSpace X] [T2Space X] [PreconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- A space that is a continuum is compact. -/
theorem toCompact (h : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    CompactSpace X := h.1

/-- A space that is a continuum is Hausdorff. -/
theorem toT2 (h : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    T2Space X := h.2.1

/-- A space that is a continuum is connected. -/
theorem toConnected (h : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    PreconnectedSpace X := h.2.2

end ContinuumSpace

namespace StoneSpace

/-- Being a Stone space is invariant under homeomorphism. -/
theorem invariant (e : X ≃ₜ Y) :
    (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) ↔
      (CompactSpace Y ∧ T2Space Y ∧ TotallyDisconnectedSpace Y) := by
  rw [Homeomorph.compactSpace_iff e,
    Homeomorph.t2Space_iff e,
    Homeomorph.totallyDisconnectedSpace_iff e]

/-- The defining conditions for being a Stone space. -/
theorem intro [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- A space that is a Stone space is compact. -/
theorem toCompact (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    CompactSpace X := h.1

/-- A space that is a Stone space is Hausdorff. -/
theorem toT2 (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    T2Space X := h.2.1

/-- A space that is a Stone space is totally disconnected. -/
theorem toTotallyDisconnected (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TotallyDisconnectedSpace X := h.2.2

end StoneSpace

end TopologyByExample.PropertyCombinations

end
end _Consolidated_003
