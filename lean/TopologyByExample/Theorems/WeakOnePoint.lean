/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Sequential limits in the one-point compactification of a KC space

A sequence converging to an original point eventually lies in a compact subset of
the original space. If compact subsets there are closed, the point at infinity cannot
be another limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [KCSpace X]

private theorem eq_of_tendsto_coe_of_kcSpace {u : ℕ → OnePoint X} {x : X}
    {y : OnePoint X} (hx : Tendsto u atTop (𝓝 ↑x)) (hy : Tendsto u atTop (𝓝 y)) :
    (x : OnePoint X) = y := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hx.eventually (isOpen_range_coe.eventually_mem (mem_range_self x)))
  choose v hv using fun n ↦ hN (n + N) (Nat.le_add_left _ _)
  have ht (z : OnePoint X) (hz : Tendsto u atTop (𝓝 z)) :
      Tendsto (((↑) : X → OnePoint X) ∘ v) atTop (𝓝 z) :=
    (hz.comp (tendsto_add_atTop_nat N)).congr fun n ↦ (hv n).symm
  have hvx : Tendsto v atTop (𝓝 x) := isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff.mpr (ht _ hx)
  have hc := hvx.isCompact_insert_range
  have hclosed : IsClosed (((↑) : X → OnePoint X) '' insert x (range v)) :=
    isClosed_image_coe.mpr ⟨KCSpace.isClosed_of_isCompact _ hc, hc⟩
  obtain ⟨z, _, rfl⟩ := hclosed.mem_of_tendsto (ht _ hy)
    (.of_forall fun n ↦ mem_image_of_mem _ (mem_insert_of_mem _ (mem_range_self n)))
  have : UniqueSequentialLimitsSpace X := uniqueSequentialLimitsSpace_of_kcSpace
  exact coe_eq_coe.mpr (UniqueSequentialLimitsSpace.eq_of_tendsto hvx
    (isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff.mpr (ht _ hy)))

/-- The one-point compactification of a KC space has unique sequential limits. -/
theorem uniqueSequentialLimitsSpace_onePoint_of_kcSpace :
    UniqueSequentialLimitsSpace (OnePoint X) where
  eq_of_tendsto {u x y} hx hy := by
    induction x using OnePoint.rec with
    | coe _ => exact eq_of_tendsto_coe_of_kcSpace hx hy
    | infty =>
      induction y using OnePoint.rec with
      | infty => rfl
      | coe _ => exact (eq_of_tendsto_coe_of_kcSpace hy hx).symm

end TopologyByExample
