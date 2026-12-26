/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionSeparation
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.LeafBundle002

/-!
# Covering dimension of a ray space

A single comparison gives a sequence with infinitely many limits, ruling
out every finite dimension bound. In the absence of comparisons we can
use the dimension bound for disjoint sums of real intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P]

/-- With a pair of comparable labels there is no finite covering dimension bound. -/
theorem not_finiteDimensional_of_lt {p q : P} (h : p < q) :
    ¬ FiniteDimensionalSpace (Space P) := by
  rintro ⟨n, hn⟩
  obtain ⟨s, hs⟩ := exists_sequence_of_lt h
  let a (i : Fin (n + 2)) : Ioi (0 : ℝ) := ⟨i.val + 1, by change (0 : ℝ) < _; positivity⟩
  apply limits_of_dimension hn s (fun i ↦ ray p (a i)) (fun i ↦ hs _)
  intro i j hij
  have he : (i.val : ℝ) + 1 = j.val + 1 :=
    congrArg Subtype.val ((isEmbedding_ray p).injective hij)
  exact Fin.ext (Nat.cast_injective (add_right_cancel he))

/-- Covering dimension at most one is equivalent to Hausdorffness. -/
theorem dimAtMostOne_iff : DimAtMostOneSpace (Space P) ↔ T2Space (Space P) := by
  rw [t2_iff]
  constructor
  · intro h p q hp
    exact not_finiteDimensional_of_lt hp ⟨1, h.out⟩
  intro h
  let : TopologicalSpace P := ⊥
  have : DiscreteTopology P := ⟨rfl⟩
  have : EmbeddableInRealLine (Ioi (0 : ℝ)) := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : DimAtMostOneSpace (Ioi (0 : ℝ)) := PolishSpaces.embeddableInRealLine_dimAtMostOne
  exact (Homeomorph.dimAtMostOneSpace_iff (homeomorphProd h)).mpr
    PolishSpaces.prod_dimAtMostOne_of_discrete

/-- Finite covering dimension is equivalent to Hausdorffness. -/
theorem finiteDimensional_iff : FiniteDimensionalSpace (Space P) ↔ T2Space (Space P) :=
  ⟨fun h ↦ t2_iff.mpr (fun _ _ hp ↦ not_finiteDimensional_of_lt hp h),
    fun h ↦ ⟨1, (dimAtMostOne_iff.mpr h).out⟩⟩

end TopologyByExample.RayResolution
