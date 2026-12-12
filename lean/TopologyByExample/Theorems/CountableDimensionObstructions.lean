/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SmallClasses

/-!
# Countability obstructions to countable dimension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countable-dimensional T₀ space, countability of all Hausdorff subspaces
forces countability of the space. -/
theorem countable_of_countableDimensional_of_countable_hausdorff [T0Space X]
    [CountableDimensionalSpace X] (h : ∀ S : Set X, T2Space S → S.Countable) :
    Countable X := by
  obtain ⟨Z, hcov, hz⟩ := CountableDimensionalSpace.out (X := X)
  apply countable_univ_iff.mp
  rw [← hcov]
  refine countable_iUnion fun i ↦ h _ ?_
  have : ZeroDimensionalSpace (Z i) := hz i
  infer_instance

/-- Noetherian countable-dimensional T₀ spaces are countable. -/
theorem countable_of_countableDimensional_noetherian [T0Space X] [CountableDimensionalSpace X]
    [NoetherianSpace X] : Countable X := by
  apply countable_of_countableDimensional_of_countable_hausdorff
  intro S ht
  have : KCSpace S := kcSpace_of_t2Space
  have : Finite S := finite_of_noetherian_of_kcSpace
  exact Set.to_countable S

/-- Hereditarily connected countable-dimensional T₀ spaces are countable. -/
theorem countable_of_countableDimensional_hereditarilyConnected [T0Space X]
    [CountableDimensionalSpace X] [HereditarilyConnectedSpace X] : Countable X := by
  apply countable_of_countableDimensional_of_countable_hausdorff
  intro S ht
  have hs : Subsingleton S := by
    constructor
    intro x y
    rcases HereditarilyConnectedSpace.specializes_or_specializes x.val y.val with h | h
    · exact (IsInducing.subtypeVal.specializes_iff.mp h).eq
    · exact (IsInducing.subtypeVal.specializes_iff.mp h).eq.symm
  exact Set.to_countable S

/-- An uncountable cocountable space is not countable-dimensional. -/
theorem CocountableTopology.not_countableDimensional {α : Type*} [Uncountable α] :
    ¬CountableDimensionalSpace (CocountableTopology α) := by
  intro h
  have : Uncountable (CocountableTopology α) := CocountableTopology.uncountable
  refine (show ¬Countable (CocountableTopology α) from not_countable) ?_
  apply countable_of_countableDimensional_of_countable_hausdorff
  intro S ht
  rcases subsingleton_or_nontrivial S with hs | hs
  · exact Set.to_countable S
  obtain ⟨x, y, hne⟩ := exists_pair_ne S
  obtain ⟨U, V, ho, hv, hx, hy, hd⟩ := t2_separation hne
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨V, hv₀, rfl⟩ := isOpen_induced_iff.mp hv
  refine ((CocountableTopology.isOpen_iff.mp hu ⟨x, hx⟩).union
    (CocountableTopology.isOpen_iff.mp hv₀ ⟨y, hy⟩)).mono ?_
  intro z hz
  by_cases hzu : z ∈ U
  · exact Or.inr fun hzv ↦ disjoint_left.mp hd (show (⟨z, hz⟩ : S) ∈ Subtype.val ⁻¹' U from hzu) hzv
  · exact Or.inl hzu

end TopologyByExample
