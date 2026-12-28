/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NestedSides
import all TopologyByExample.Theorems.LeafBundle025

/-!
# Cofinal disjoint open sets in cut-point spaces

Take a maximal family of disjoint open bands along the chain of closed
sides of cuts. It has members arbitrarily far along the chain. One can
mark each band with a closed nonisolated point by taking a boundary
point of an intermediate closed side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CutPointSpace

open ForbiddenTriples

variable {X : Type*} [TopologicalSpace X] [CutPointSpace X]

/-- Each nested chain in a cut-point space admits disjoint open bands
marked by closed nonisolated points. -/
theorem marked_bands_of_chain (s : NestedSides X) :
    ∃ M : Set (Set X), M.PairwiseDisjoint id ∧
      (∀ U ∈ M, IsOpen U ∧ (∃ F ∈ s.sides, Disjoint U F) ∧
        ∃ x ∈ U, IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X)) ∧
      ∀ F ∈ s.sides, ∃ U ∈ M, U ⊆ F := by
  apply s.bands (fun U ↦ ∃ x ∈ U, IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X))
  intro F hF
  obtain ⟨H, hh, hhf⟩ := s.smaller F hF
  obtain ⟨G, hg, hgh⟩ := s.smaller H hh
  have ho : ¬ IsOpen H := by
    intro hopen
    have hall := IsClopen.eq_univ ⟨(s.closed H hh).1, hopen⟩
      ((s.closed H hh).2.mono interior_subset)
    exact hhf.2 (hall.symm ▸ subset_univ F)
  have hn : ¬ H ⊆ interior H := fun h ↦
    ho (interior_eq_iff_isOpen.mp (Subset.antisymm interior_subset h))
  obtain ⟨x, hx, hxi⟩ := not_subset.mp hn
  have hno : ¬ IsOpen ({x} : Set X) := fun h ↦
    hxi (interior_maximal (singleton_subset_iff.mpr hx) h rfl)
  have hcl := (isClosed_or_isOpen_of_cut (cut x)).resolve_right hno
  exact ⟨G, hg, x, ⟨s.inside H hh F hF hhf hx,
    fun hm ↦ hxi (s.inside G hg H hh hgh hm)⟩, hcl, hno⟩

/-- A chain of nonempty closed sets with empty intersection and a disjoint
family of marked open sets. Each open set misses some member of the chain,
and each member of the chain contains one of the open sets. -/
theorem marked_bands :
    ∃ c M : Set (Set X), IsChain (· ⊆ ·) c ∧ c.Nonempty ∧ (∀ F ∈ c, IsClosed F) ∧
      ⋂₀ c = ∅ ∧ M.PairwiseDisjoint id ∧
      (∀ U ∈ M, IsOpen U ∧ (∃ F ∈ c, Disjoint U F) ∧
        ∃ x ∈ U, IsClosed ({x} : Set X) ∧ ¬ IsOpen ({x} : Set X)) ∧
      ∀ F ∈ c, ∃ U ∈ M, U ⊆ F := by
  obtain ⟨s⟩ := nestedSides (X := X)
  obtain ⟨M, h⟩ := marked_bands_of_chain s
  exact ⟨s.sides, M, s.chain, s.inhabited, fun F hF ↦ (s.closed F hF).1, s.empty, h⟩

end TopologyByExample.CutPointSpace
