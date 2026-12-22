/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionComponents
public import TopologyByExample.Theorems.DispersionPathDensity
import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Tactic.TFAE

/-!
# Separability from the singleton path components

Given a countable dispersion set in an R₀ space, the only points that might
have to be added to make the set dense are the singleton path components.
When path components are open, these points form a clopen discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DispersionPathDensity

variable {X : Type*} [TopologicalSpace X] [R0Space X] [HasCountableDispersionSet X]

/-- At most countably many singleton path components suffice for separability. -/
theorem separable_of_singletons (hc : {x : X | pathComponent x = {x}}.Countable) :
    SeparableSpace X := by
  obtain ⟨D, hcD, hd⟩ := exists_set (X := X)
  refine ⟨⟨_, hcD.union hc, fun x ↦ ?_⟩⟩
  by_cases h : ∃ y, Joined x y ∧ x ≠ y
  · obtain ⟨y, hy, hne⟩ := h
    exact closure_mono subset_union_left (seqClosure_subset_closure (hd hy hne))
  apply subset_closure
  right
  exact Subset.antisymm (fun y hy ↦ (not_ne_iff.mp fun hn ↦ h ⟨y, hy, hn⟩).symm)
    (singleton_subset_iff.mpr (mem_pathComponent_self x))

/-- The countable chain condition controls the singleton path components. -/
theorem paths_ccc (ho : LocalHomotopy.OpenPathComponents X)
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SeparableSpace X :=
  separable_of_singletons (DispersionIsolated.countable_singleton_paths ho h)

/-- Countable extent suffices with open path components. -/
theorem paths_extent (ho : LocalHomotopy.OpenPathComponents X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : SeparableSpace X :=
  separable_of_singletons (DispersionComponents.extent_singleton_paths ho he)

/-- Countably many homeomorphisms suffice with open path components. -/
theorem paths_countable [CountableHomeomorphismGroup X] (ho : LocalHomotopy.OpenPathComponents X) :
    SeparableSpace X :=
  separable_of_singletons
    (DispersionIsolated.finite_singleton_paths ho (.inl inferInstance)).countable

/-- A torsion homeomorphism group suffices with open path components. -/
theorem paths_torsion [TorsionHomeomorphismGroup X] (ho : LocalHomotopy.OpenPathComponents X) :
    SeparableSpace X :=
  separable_of_singletons
    (DispersionIsolated.finite_singleton_paths ho (.inr (.inl inferInstance))).countable

/-- An abelian homeomorphism group suffices with open path components. -/
theorem paths_abelian [AbelianHomeomorphismGroup X] (ho : LocalHomotopy.OpenPathComponents X) :
    SeparableSpace X :=
  separable_of_singletons
    (DispersionIsolated.finite_singleton_paths ho (.inr (.inr inferInstance))).countable

/-- Separability has a common characterisation for locally connected spaces
and spaces with open path components under the dispersion hypothesis. -/
theorem separability_criteria (h : LocallyConnectedSpace X ∨ LocalHomotopy.OpenPathComponents X) :
    List.TFAE [SeparableSpace X,
      ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable,
      WeaklyLindelofSpace X, (DispersionIsolated.isolated X).Countable] := by
  tfae_have 1 → 2 := fun _ ↦ countableChainCondition_of_separableSpace
  tfae_have 2 → 3 := WeaklyLindelofSpace.of_ccc
  tfae_have 3 → 4 := by
    intro hw
    rcases h with hl | ho
    · exact DispersionComponents.weak_isolated LocalHomotopy.components_of_local
    · exact DispersionComponents.weak_paths_isolated ho
  tfae_have 4 → 1 := by
    intro hi
    rcases h with hl | ho
    · exact DispersionIsolated.separable hi
    apply separable_of_singletons
    exact hi.mono fun x hx ↦ show IsOpen ({x} : Set X) from
      (show pathComponent x = {x} from hx) ▸ LocalHomotopy.paths_iff.mp ho x
  tfae_finish

end TopologyByExample.DispersionPathDensity
