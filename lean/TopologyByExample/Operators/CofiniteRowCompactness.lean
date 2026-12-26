/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteRow
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.DowkerTransfers
import Mathlib.Tactic.TypeStar

/-!
# Compactness and separation of cofinite row extensions

A nonempty base supplies a limit for the entire row. Conversely the
base is closed, so it inherits several covering properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CofiniteRow

variable {X : Type*} [TopologicalSpace X]

/-- The row of clopen singletons does not affect the Kolmogorov axiom. -/
theorem t0_iff : T0Space (CofiniteRow X) ↔ T0Space X := by
  refine ⟨fun _ ↦ closed_base.isEmbedding.t0Space, fun _ ↦
    (t0Space_iff_inseparable _).mpr ?_⟩
  rintro (x | n) y h
  · cases y with
    | base z => exact congrArg base (closed_base.isInducing.inseparable_iff.mp h).eq
    | dot m => exact ((h.mem_open_iff (clopen_dot m).2).mpr rfl : base x = dot m)
  exact ((h.mem_open_iff (clopen_dot n).2).mp rfl : y = dot n).symm

omit [TopologicalSpace X] in
private theorem union_with_row (x : X) :
    base '' (univ : Set X) ∪ insert (base x) (range dot) = univ := by
  refine eq_univ_of_forall ?_
  rintro (y | n)
  · exact .inl (mem_image_of_mem base (mem_univ y))
  exact .inr (.inr (mem_range_self n))

/-- Compactness of a cofinite row extension of a nonempty space. -/
theorem compact_iff [Nonempty X] : CompactSpace (CofiniteRow X) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ closed_base.compactSpace, fun _ ↦ ⟨?_⟩⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  rw [← union_with_row x]
  exact (isCompact_univ.image continuous_base).union (tendsto_dot x).isCompact_insert_range

/-- Countable compactness of a cofinite row extension of a nonempty space. -/
theorem countablyCompact_iff [Nonempty X] :
    CountablyCompactSpace (CofiniteRow X) ↔ CountablyCompactSpace X := by
  refine ⟨fun _ ↦ closed_base.countablyCompactSpace, fun h ↦ ⟨?_⟩⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  rw [← union_with_row x]
  exact (h.isCountablyCompact_univ.image continuous_base).union
    (tendsto_dot x).isCompact_insert_range.isCountablyCompact

/-- Adding the row preserves and reflects σ-compactness, even for an empty space. -/
theorem sigmaCompact_iff : SigmaCompactSpace (CofiniteRow X) ↔ SigmaCompactSpace X := by
  refine ⟨fun _ ↦ closed_base.sigmaCompactSpace, fun _ ↦ isSigmaCompact_univ_iff.mp ?_⟩
  obtain ⟨K, hk, he⟩ := isSigmaCompact_univ (X := X)
  refine ⟨fun n ↦ insert (dot n) (base '' K n), fun n ↦
    ((hk n).image continuous_base).insert _, eq_univ_of_forall ?_⟩
  rintro (x | n)
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ n, K n)
    exact mem_iUnion.mpr ⟨n, .inr (mem_image_of_mem _ hn)⟩
  exact mem_iUnion.mpr ⟨n, mem_insert _ _⟩

/-- Reflection of countable metacompactness. -/
theorem countablyMetacompact (h : CountablyMetacompactSpace (CofiniteRow X)) :
    CountablyMetacompactSpace X :=
  closed_base.countablyMetacompactSpace

/-- Reflection of the D-space property. -/
theorem vanDouwenD (h : VanDouwenDSpace (CofiniteRow X)) : VanDouwenDSpace X :=
  h.of_closedEmbedding closed_base

end TopologyByExample.CofiniteRow
