/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.OrderTwoTorsion
import all TopologyByExample.Theorems.DimensionOneCompactSupports
import all TopologyByExample.Theorems.PeanoRecognitionLocal

/-!
# Local control of paths in R₀ spaces of dimension at most one

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.TailDimension

open CWComplexes

variable {X : Type*} [TopologicalSpace X] [DimAtMostOneSpace X] [R0Space X]

private theorem refine_r0 (K : Set X) (hk : IsCompact K) :
    CoverSheetColour.BoundedRefinements K 1 := by
  classical
  apply boundedRefinements hk
  intro D hd hc he
  have hpt (x : X) : ∃ i, Disjoint (closure ({x} : Set X)) (D i) := by
    obtain ⟨i, hi⟩ := he x
    exact ⟨i, disjoint_left.mpr fun y hy h ↦
      hi ((specializes_iff_mem_closure.mp (specializes_iff_mem_closure.mpr hy).symm) |>
        closure_minimal (singleton_subset_iff.mpr h) (hc i))⟩
  obtain ⟨i, hi⟩ := compact_bound hd hc he hk
  refine ⟨i, disjoint_left.mpr fun z hz h ↦ ?_⟩
  obtain ⟨x, hx, y, hy, hzy⟩ :=
    contact hd hc hpt (hk.inter_right (isClosed_core D)) inter_subset_right hz
  have hzx := (specializes_iff_mem_closure.mpr hzy).trans (specializes_iff_mem_closure.mpr hy).symm
  exact disjoint_left.mp hi hx.1 (closure_minimal (singleton_subset_iff.mpr h) (hc i)
    (specializes_iff_mem_closure.mp hzx))

/-- Local control of paths gives torsion-free fundamental groups in R₀ spaces of
dimension at most one. -/
theorem r0_torsionFree (h : SemilocallySimple X) : TorsionFreeFundamentalGroupSpace X :=
  CyclicChains.torsionFree_dimOne_of_refinements h refine_r0

/-- Local path connectedness and semilocal simple connectivity control torsion
in dimension at most one under the R₀ axiom. -/
theorem r0_path [LocallyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  r0_torsionFree (PolishSpaces.trivial_paths h)

/-- Simply connected neighbourhoods control torsion in dimension at most one
under the R₀ axiom. -/
theorem r0_weak (h : LocalHomotopy.WeakLocalSimple X) :
    TorsionFreeFundamentalGroupSpace X :=
  r0_torsionFree (SemilocallySimple.of_weak h)

/-- Semilocal contractibility controls torsion in dimension at most one under the R₀ axiom. -/
theorem r0_contract (h : LocalHomotopy.SemiContractible X) :
    TorsionFreeFundamentalGroupSpace X :=
  r0_torsionFree (SemilocallySimple.of_semiContractible h)

end TopologyByExample.TailDimension
