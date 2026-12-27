/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PrivateCocountableExtension
public import TopologyByExample.Operators.CopiesDensity
import Mathlib.Tactic.TypeStar

/-!
# Density in the two co-countable extensions

A countable intersection of neighbourhoods of an original point contains
all but countably many of the copies belonging to that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

open LadderTree (I)

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N]

namespace CocountableExtension

/-- The original space and the new clopen copies in a co-countable extension. -/
theorem clopenCopies : CocountableCopyFamily (base : X → CocountableExtension X N) copy where
  base := isClosedEmbedding_base
  opened := isOpenEmbedding_copy
  closed := isClosedEmbedding_copy
  apart _ _ _ he := by cases he
  index _ _ _ _ he := (copy.inj he).1
  cover := by
    rintro (x | ⟨j, n⟩)
    · exact Or.inl (mem_range_self x)
    exact Or.inr ⟨j, mem_range_self n⟩
  whole G hg x hx := by
    obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
    have hc (n : ℕ) : {a : I | (some x, a) ∈ missed (U n)}.Countable := by
      obtain ⟨W, -, hw, ht⟩ := (hu n).2.2 x (mem_iInter.mp hx n)
      apply (countable_slice ht (some x)).mono
      exact fun _ hm ↦ ⟨hm, mem_over_some.mpr hw⟩
    obtain ⟨a, _, ha⟩ := not_subset.mp fun hs ↦ not_countable_univ ((countable_iUnion hc).mono hs)
    exact ⟨(some x, a), fun m ↦ mem_iInter.mpr fun n ↦ by_contra fun h ↦
      ha (mem_iUnion.mpr ⟨n, m, h⟩)⟩

variable [Nonempty X] [Nonempty N]

/-- Isolated points are dense exactly when they are dense in the second space. -/
theorem denseIsolated_iff : DenseIsolatedPoints (CocountableExtension X N) ↔
    DenseIsolatedPoints N :=
  clopenCopies.denseIsolated_iff

/-- The extension is resolvable exactly when the second space is. -/
theorem resolvable_iff : ResolvableSpace (CocountableExtension X N) ↔ ResolvableSpace N :=
  clopenCopies.resolvable_iff

/-- The half separation axiom in the co-countable extension. -/
theorem tHalf_iff : THalfSpace (CocountableExtension X N) ↔ T1Space X ∧ THalfSpace N :=
  clopenCopies.tHalf_iff

/-- The nodec condition in the co-countable extension. -/
theorem nodec_iff : NodecSpace (CocountableExtension X N) ↔
    DiscreteTopology X ∧ PartitionTopologySpace N :=
  clopenCopies.nodec_iff

/-- Submaximality of the co-countable extension. -/
theorem submaximal_iff : SubmaximalSpace (CocountableExtension X N) ↔
    DiscreteTopology X ∧ DiscreteTopology N :=
  clopenCopies.submaximal_iff

end CocountableExtension

namespace PrivateCocountableExtension

/-- The original space and the new clopen copies in a private co-countable extension. -/
theorem clopenCopies : CocountableCopyFamily (base : X → PrivateCocountableExtension X N) copy where
  base := isClosedEmbedding_base
  opened := isOpenEmbedding_copy
  closed := isClosedEmbedding_copy
  apart _ _ _ he := by cases he
  index _ _ _ _ he := (copy.inj he).1
  cover := by
    rintro (x | ⟨j, n⟩)
    · exact Or.inl (mem_range_self x)
    exact Or.inr ⟨j, mem_range_self n⟩
  whole G hg x hx := by
    obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
    have hc (n : ℕ) := countable_missed (hu n) (mem_iInter.mp hx n)
    obtain ⟨a, _, ha⟩ := not_subset.mp fun hs ↦
      CocountableExtension.not_countable_univ ((countable_iUnion hc).mono hs)
    exact ⟨(x, a), fun m ↦ mem_iInter.mpr fun n ↦ by_contra fun h ↦
      ha (mem_iUnion.mpr ⟨n, m, h⟩)⟩

variable [Nonempty X] [Nonempty N]

/-- Isolated points are dense exactly when they are dense in the second space. -/
theorem denseIsolated_iff : DenseIsolatedPoints (PrivateCocountableExtension X N) ↔
    DenseIsolatedPoints N :=
  clopenCopies.denseIsolated_iff

/-- The extension is resolvable exactly when the second space is. -/
theorem resolvable_iff : ResolvableSpace (PrivateCocountableExtension X N) ↔ ResolvableSpace N :=
  clopenCopies.resolvable_iff

/-- The half separation axiom in the private co-countable extension. -/
theorem tHalf_iff : THalfSpace (PrivateCocountableExtension X N) ↔ T1Space X ∧ THalfSpace N :=
  clopenCopies.tHalf_iff

/-- The nodec condition in the private co-countable extension. -/
theorem nodec_iff : NodecSpace (PrivateCocountableExtension X N) ↔
    DiscreteTopology X ∧ PartitionTopologySpace N :=
  clopenCopies.nodec_iff

/-- Submaximality of the private co-countable extension. -/
theorem submaximal_iff : SubmaximalSpace (PrivateCocountableExtension X N) ↔
    DiscreteTopology X ∧ DiscreteTopology N :=
  clopenCopies.submaximal_iff

end PrivateCocountableExtension

end TopologyByExample
