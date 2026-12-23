/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitTools
public import TopologyByExample.Theorems.UniversalGroupDimension

/-!
# TBE-OP-0478: no universal one-dimensional separable metrizable Abelian group

Thin wrapper delegating to `TopologyByExample.UniversalGroupDimension`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Filter Real TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0478

/-- The real line has covering dimension at most one. -/
theorem realLine_coveringDimLe_one : OpenProblems.CoveringDimLe 1 ℝ :=
  UniversalGroupDimension.realLine_coveringDimLe_one

/-- The circle has covering dimension at most one. -/
theorem circle_coveringDimLe_one : OpenProblems.CoveringDimLe 1 Circle :=
  UniversalGroupDimension.circle_coveringDimLe_one

/-- A space containing a closed copy of the square `[0, 1]²` does not have covering dimension at
most one. -/
theorem not_coveringDimLe_one_of_isClosedEmbedding {X : Type*} [TopologicalSpace X]
    {f : (Fin 2 → unitInterval) → X}
    (hf : IsClosedEmbedding f) : ¬OpenProblems.CoveringDimLe 1 X :=
  UniversalGroupDimension.not_coveringDimLe_one_of_isClosedEmbedding hf

/-- The range of an embedding of a locally compact space into a Hausdorff space is locally closed
at each of its points. -/
theorem isLocallyClosedAt_range {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [LocallyCompactSpace X] [T2Space Y] {f : X → Y} (hf : IsEmbedding f) (x : X) :
    IsLocallyClosedAt (range f) (f x) :=
  UniversalGroupDimension.isLocallyClosedAt_range hf x

/-- The image of a locally compact group under an embedding homomorphism into a Hausdorff group
is closed. -/
theorem isClosed_range_of_isEmbedding {H G : Type*} [Group H] [TopologicalSpace H]
    [LocallyCompactSpace H] [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    (φ : H →* G) (hφ : IsEmbedding φ) : IsClosed (range φ) :=
  UniversalGroupDimension.isClosed_range_of_isEmbedding φ hφ

/-- A compact subgroup of the real line (written multiplicatively) is trivial. -/
theorem eq_one_of_isCompact {S : Subgroup (Multiplicative ℝ)}
    (hS : IsCompact (S : Set (Multiplicative ℝ))) {a : Multiplicative ℝ} (ha : a ∈ S) : a = 1 :=
  UniversalGroupDimension.eq_one_of_isCompact hS ha

/-- If the line and the circle embed as subgroups of a Hausdorff group, the two copies meet only
in the identity. -/
theorem eq_one_of_mem_range {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ) (ψ : Circle →* G)
    (hψ : Continuous ψ) {a : Multiplicative ℝ} (ha : φ a ∈ range ψ) : a = 1 :=
  UniversalGroupDimension.eq_one_of_mem_range φ hφ ψ hψ ha

/-- If the line and the circle embed as subgroups of a commutative Hausdorff group `G`, then the
square `[0, 1]²` has a closed embedding into `G`. -/
theorem exists_isClosedEmbedding_square {G : Type*} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ)
    (ψ : Circle →* G) (hψ : IsEmbedding ψ) :
    ∃ f : (Fin 2 → unitInterval) → G, IsClosedEmbedding f :=
  UniversalGroupDimension.exists_isClosedEmbedding_square φ hφ ψ hψ

/-- **TBE-OP-0478.** There is no separable metrizable Abelian Hausdorff topological group of
covering dimension at most one that contains a copy of every such group as a topological
subgroup: the real line and the circle would force a closed copy of the square. -/
theorem disproved : ¬TopologicalGroups.ArhangelskiiUniversalSeparableMetricAbelianGroupDimN := by
  intro h
  obtain ⟨G, _, _, _, _, _, _, hdim, huniv⟩ := h 1
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : SeparableSpace (Multiplicative ℝ) := inferInstanceAs (SeparableSpace ℝ)
  have : MetrizableSpace (Multiplicative ℝ) := inferInstanceAs (MetrizableSpace ℝ)
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance inferInstance
    inferInstance realLine_coveringDimLe_one
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance inferInstance inferInstance
    circle_coveringDimLe_one
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square φ hφ ψ hψ
  exact not_coveringDimLe_one_of_isClosedEmbedding hf hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp0478
