/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionCriteria
public import TopologyByExample.Spaces.OrdinalFunctionCovers
public import TopologyByExample.Spaces.OrdinalFunctionCategory
public import TopologyByExample.Spaces.OrdinalFunctionSmall
public import TopologyByExample.Spaces.OrdinalFunctionDimension
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Data.ZMod.Basic
import TopologyByExample.Theorems.CpClopen

/-!
# Profiles of the ordinal function groups

The countable and uncountable domains exhibit two separate thresholds,
one for separation and one for embeddability in Σ-products.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

theorem game_transfer {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hc : CompactSpace X) (hs : ScatteredSpace X) (hm : MetrizableSpace Y) :
    WSpace (PointwiseFunctionSpace X Y) :=
  scattered_game

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G]

theorem zero_dimensional [ZeroDimensionalSpace G] : ZeroDimensionalSpace (Space α G) :=
  PointwiseFunctionSpace.zeroDimensional inferInstance

theorem hausdorff [MetrizableSpace G] : T2Space (Space α G) := by
  have := tychonoff α G
  infer_instance

theorem completely_regular [MetrizableSpace G] : CompletelyRegularSpace (Space α G) := by
  have := tychonoff α G
  infer_instance

theorem nonempty [Zero G] : Nonempty (Space α G) := ⟨origin α G⟩

theorem infinite [Zero G] [T1Space G] [Nontrivial G] : Infinite (Space α G) :=
  infinite_iff.mpr ((aleph0_le_aleph _).trans (size_lower α G))

theorem nondegenerate [Zero G] [T1Space G] [Nontrivial G] : Nontrivial (Space α G) := by
  have := infinite α G
  infer_instance

theorem not_gdelta_points [Zero G] [Nontrivial G] (h : 0 < α) :
    ¬∀ f : Space α G, IsGδ ({f} : Set (Space α G)) :=
  fun hv ↦ not_gdelta G h _ (hv (origin α G))

/-- The index whose aleph is the size of the power set of the continuum. -/
def powerIndex : Ordinal.{0} :=
  (mem_range_aleph_iff.mpr (aleph0_le_continuum.trans (cantor _).le)).choose

theorem powerIndex_spec : aleph powerIndex = 2 ^ 𝔠 :=
  (mem_range_aleph_iff.mpr (aleph0_le_continuum.trans (cantor _).le)).choose_spec

theorem power_large (h : aleph α = 2 ^ 𝔠) : 𝔠 < aleph α := (cantor _).trans_eq h.symm

theorem one_le_continuum : aleph 1 ≤ 𝔠 := aleph_one_le_iff.mpr aleph0_lt_continuum

theorem vector_nondiscrete [RealVectorTopologySpace G] [Nontrivial G] :
    ¬ DiscreteTopology G := by
  intro h
  exact vector_has_path G inferInstance

end TopologyByExample.OrdinalFunction
