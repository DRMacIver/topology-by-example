/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Closure
public import Mathlib.Topology.MetricSpace.Bounded

/-!
# Finite open chains and their nested limits

This is preliminary infrastructure for the crooked-chain construction of a
pseudo-arc. It does not assert that a sequence of crooked refinements exists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.PseudoArcChains

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty finite chain of open sets. Links need not be connected. -/
structure OpenChain (X : Type*) [TopologicalSpace X] where
  /-- The number of links. -/
  length : ℕ
  /-- A chain has at least one link. -/
  length_pos : 0 < length
  /-- The ordered links. -/
  link : Fin length → Set X
  /-- Each link is open. -/
  isOpen_link : ∀ i, IsOpen (link i)
  /-- Exactly equal or adjacent links meet. -/
  inter_nonempty : ∀ i j, (link i ∩ link j).Nonempty ↔
    i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1

/-- The union of a chain's links. -/
def OpenChain.support (C : OpenChain X) : Set X := ⋃ i, C.link i

/-- The union of a chain is open, without any connectedness assumption. -/
theorem OpenChain.isOpen_support (C : OpenChain X) : IsOpen C.support :=
  isOpen_iUnion C.isOpen_link

/-- Closure refinement requires every fine link's closure to fit in a coarse link. -/
def OpenChain.ClosureRefines (D C : OpenChain X) : Prop :=
  ∀ j, ∃ i, closure (D.link j) ⊆ C.link i

/-- Finiteness upgrades linkwise closure refinement to refinement of the whole union. -/
theorem OpenChain.ClosureRefines.closure_support_subset {D C : OpenChain X}
    (h : D.ClosureRefines C) : closure D.support ⊆ C.support := by
  rw [OpenChain.support, closure_iUnion_of_finite]
  refine iUnion_subset fun j ↦ ?_
  obtain ⟨i, hi⟩ := h j
  exact hi.trans (subset_iUnion C.link i)

/-- The intersection of the unions of a sequence of chains. -/
def limitSet (C : ℕ → OpenChain X) : Set X := ⋂ n, (C n).support

/-- Closure refinement identifies the open-union intersection with a closed-set intersection. -/
theorem limitSet_eq_iInter_closure (C : ℕ → OpenChain X)
    (h : ∀ n, (C (n + 1)).ClosureRefines (C n)) :
    limitSet C = ⋂ n, closure (C n).support := by
  apply Subset.antisymm
  · exact iInter_mono fun _ ↦ subset_closure
  · intro x hx
    exact mem_iInter.mpr fun n ↦ (h n).closure_support_subset (mem_iInter.mp hx (n + 1))

/-- The limit of closure-refining finite chains is closed. -/
theorem isClosed_limitSet (C : ℕ → OpenChain X)
    (h : ∀ n, (C (n + 1)).ClosureRefines (C n)) : IsClosed (limitSet C) := by
  rw [limitSet_eq_iInter_closure C h]
  exact isClosed_iInter fun _ ↦ isClosed_closure

variable {Y : Type*} [MetricSpace Y]

/-- A strict mesh bound stated directly in terms of distances within each link. -/
def OpenChain.HasMesh (C : OpenChain Y) (ε : ℝ) : Prop :=
  ∀ i, ∀ x ∈ C.link i, ∀ y ∈ C.link i, dist x y < ε

/-- A finite chain with bounded mesh has bounded union. -/
theorem OpenChain.HasMesh.isBounded_support {C : OpenChain Y} {ε : ℝ}
    (h : C.HasMesh ε) : Bornology.IsBounded C.support := by
  apply Bornology.isBounded_iUnion.mpr
  intro i
  exact Metric.isBounded_iff.mpr ⟨ε, fun x hx y hy ↦ (h i x hx y hy).le⟩

/-- In a proper metric space, closure refinement and a bounded first mesh give compactness. -/
theorem isCompact_limitSet [ProperSpace Y] (C : ℕ → OpenChain Y) {ε : ℝ}
    (h : ∀ n, (C (n + 1)).ClosureRefines (C n)) (hmesh : (C 0).HasMesh ε) :
    IsCompact (limitSet C) := by
  exact Metric.isCompact_iff_isClosed_bounded.mpr
    ⟨isClosed_limitSet C h, hmesh.isBounded_support.subset (iInter_subset _ 0)⟩

/-- A point retained by every stage lies in the limit. -/
theorem mem_limitSet {C : ℕ → OpenChain X} {x : X}
    (h : ∀ n, x ∈ (C n).support) : x ∈ limitSet C :=
  mem_iInter.mpr h

end TopologyByExample.PseudoArcChains
