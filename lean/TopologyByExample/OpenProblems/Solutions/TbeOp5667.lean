/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.CompactOpenPermutations
public import TopologyByExample.Spaces.ModifiedFort

/-!
# Homeomorphisms of the modified Fort space

Every open set meeting one of the added points has finite complement.
A compact subset of an open set missing both added points is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5667

private theorem cofinite_at_new {X : Type} {U : Set (ModifiedFort X)} (ho : IsOpen U)
    {b : Bool} (hb : ModifiedFort.infty b ∈ U) : Uᶜ.Finite := by
  refine (((ModifiedFort.isOpen_iff.mp ho b hb).image ModifiedFort.some).union
    (finite_range (ModifiedFort.infty (X := X)))).subset ?_
  intro z hz
  cases z with
  | coe x => exact Or.inl ⟨x, hz, rfl⟩
  | infty i => exact Or.inr (mem_range_self i)

private theorem finite_or_finite_compl {X : Type} {K U : Set (ModifiedFort X)}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) : K.Finite ∨ Uᶜ.Finite := by
  by_cases h : ∃ b, ModifiedFort.infty b ∈ U
  · obtain ⟨b, hb⟩ := h
    exact Or.inr (cofinite_at_new hU hb)
  left
  have iso : ∀ x ∈ K, IsOpen ({x} : Set (ModifiedFort X)) := by
    intro x hx
    cases x with
    | coe x => exact ModifiedFort.isOpen_singleton_some x
    | infty b => exact (h ⟨b, hKU hx⟩).elim
  exact CompactOpenPermutations.finite_of_isolated hK iso

/-- The compact-open homeomorphism group of any modified Fort space is a topological group. -/
theorem compact_open (X : Type) : CompactOpenHomeoGroup (ModifiedFort X) :=
  CompactOpenPermutations.of_scattered finite_or_finite_compl

/-- The modified Fort space on the reals has a topological compact-open homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchModifiedFortHasCompactOpenHomeoGroup := compact_open ℝ

end TopologyByExample.OpenProblems.Solutions.TbeOp5667
