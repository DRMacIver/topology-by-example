/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Spaces.TinyBundle007
public import TopologyByExample.Spaces.OverlappingSequences
public import TopologyByExample.Spaces.TwoLimitLattice
import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Tactic.TypeStar

/-!
# Submaximal spaces from discrete remainders

A closed discrete set containing all the nonisolated points forces
submaximality. This applies in particular to arbitrary Ψ-spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A T₁⁄₂ Alexandrov space is submaximal. -/
theorem THalfSpace.submaximal_of_alexandrov [AlexandrovDiscrete X] (h : THalfSpace X) :
    SubmaximalSpace X := by
  intro A ha
  apply isClosed_compl_iff.mp
  have hc : ∀ x ∈ Aᶜ, IsClosed ({x} : Set X) :=
    fun x hx ↦ (h x).resolve_left fun ho ↦ hx (ha.mem_of_isOpen_singleton ho)
  have aux (F : Set X) (hf : ∀ x ∈ F, IsClosed ({x} : Set X)) : IsClosed F := by
    simpa using isClosed_iUnion₂ hf
  exact aux _ hc

/-- Finitely many exceptional points suffice in a T₁ space. -/
theorem SubmaximalSpace.of_finite_exceptional [T1Space X] {F : Set X} (hf : F.Finite)
    (hi : ∀ x ∉ F, IsOpen ({x} : Set X)) : SubmaximalSpace X := by
  intro A ha
  exact isClosed_compl_iff.mp (hf.subset fun x hx ↦ by
    by_contra hn
    exact hx (ha.mem_of_isOpen_singleton (hi x hn))).isClosed

namespace PsiSpace

/-- A Ψ-space is submaximal for any family of subsets of the natural numbers. -/
theorem submaximal {𝒜 : Set (Set ℕ)} : SubmaximalSpace (PsiSpace 𝒜) := by
  intro A ha
  apply isOpen_iff.mpr
  intro B _
  exact finite_empty.subset fun n hn ↦ hn.2
    (ha.mem_of_isOpen_singleton (isOpen_singleton_nat n))

end PsiSpace

namespace TwoLimitLattice

/-- Every lattice point other than a limit point is isolated. -/
theorem submaximal : SubmaximalSpace TwoLimitLattice := by
  refine SubmaximalSpace.of_finite_exceptional (finite_range lim) ?_
  rintro (⟨m, n⟩ | b) hx
  · exact isOpen_singleton_pt m n
  exact (hx (mem_range_self b)).elim

end TwoLimitLattice

namespace OverlappingSequences

open Space

/-- Only the two poles can fail to be isolated. -/
theorem submaximal : SubmaximalSpace Space := by
  refine SubmaximalSpace.of_finite_exceptional (finite_range pole) ?_
  intro x hx
  cases x with
  | pole b => exact (hx (mem_range_self b)).elim
  | dot c n =>
    rintro _ rfl
    have he : patch (dot c n) = {dot c n} := by
      ext y
      cases y <;> simp [patch]
    simp [he]

end OverlappingSequences

end TopologyByExample
