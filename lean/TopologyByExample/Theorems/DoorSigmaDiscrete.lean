/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCoversSize
public import TopologyByExample.Theorems.DiscreteCoversUnions
public import TopologyByExample.Theorems.LeafBundle020

/-!
# Discrete covers of door spaces

A zero-dimensional subspace has at most one nonisolated point, so countable
dimension suffices for a σ-discrete cover. The obstruction to such covers
is consequently equivalent to the existence of a measurable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DoorSpace

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem of_zeroDimensional [DoorSpace X] [ZeroDimensionalSpace X] :
    SigmaDiscreteSpace X := by
  let I := {x : X | IsOpen ({x} : Set X)}
  have hd : IsDiscrete I := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, hx, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩
  have hs : Iᶜ.Subsingleton := by
    intro x hx y hy
    by_contra hne
    have hc := (out ({y} : Set X)).resolve_left hy
    obtain ⟨U, hu, hxu, hs⟩ := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
      (inferInstance : ZeroDimensionalSpace X)).exists_subset_of_mem_open
        (show x ∈ ({y} : Set X)ᶜ from hne) hc.isOpen_compl
    exact not_separated hx hy hu.isOpen hu.isClosed.isOpen_compl hxu
      (fun h ↦ hs h rfl) disjoint_compl_right
  refine ⟨fun n ↦ if n = 0 then I else Iᶜ, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · by_cases hx : x ∈ I
    · exact mem_iUnion.mpr ⟨0, hx⟩
    exact mem_iUnion.mpr ⟨1, hx⟩
  dsimp only
  split
  · exact hd
  · exact hs.isDiscrete

/-- Countable dimension of a door space gives a σ-discrete cover. -/
theorem sigmaDiscrete_of_countableDimensional [DoorSpace X] [CountableDimensionalSpace X] :
    SigmaDiscreteSpace X := by
  obtain ⟨A, he, hd⟩ := CountableDimensionalSpace.out (X := X)
  refine SigmaDiscreteSpace.of_iUnion A (fun i ↦ ?_) he
  have : DoorSpace (A i) := of_embedding IsEmbedding.subtypeVal
  have := hd i
  exact of_zeroDimensional

/-- A door space without a σ-discrete cover exists precisely when
there is a measurable cardinal. -/
theorem exists_not_sigmaDiscrete_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), DoorSpace X ∧ ¬SigmaDiscreteSpace X) ↔
      ∃ A : Type u, BelowMeasurable.MeasurableSize A := by
  rw [← exists_not_countableDimensional_iff]
  constructor
  · rintro ⟨X, t, hd, hn⟩
    exact ⟨X, t, hd, fun _ ↦ hn sigmaDiscrete_of_countableDimensional⟩
  rintro ⟨X, t, hd, hn⟩
  exact ⟨X, t, hd, fun _ ↦ hn SigmaDiscreteSpace.countableDimensional⟩

end TopologyByExample.DoorSpace
