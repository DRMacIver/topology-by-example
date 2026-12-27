/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsCompact
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Metacompactness

/-!
# Scatteredness and point-finite refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} {k n : ℕ}

/-- A point of maximal size in a subspace is isolated there. -/
theorem scattered : ScatteredSpace (Point D k n) := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro S hS
  let I := (fun x : Point D k n ↦ x.val.card) '' S
  have hi : I.Finite := (finite_Iic n).subset (by
    rintro _ ⟨x, _, rfl⟩
    exact x.upper)
  obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := hi.exists_maximal (hS.image _)
  have h : ∀ y ∈ S, y.val.card ≤ x.val.card := by
    intro y hy
    exact le_of_not_gt fun lt ↦ lt.not_ge (hm (mem_image_of_mem _ hy) lt.le)
  refine ⟨x, hx, star x.val, (clopen _).isOpen.mem_nhds (Finset.Subset.refl _), ?_⟩
  rw [inter_comm, isolate hx h]

/-- Only finitely many stars based at points of the space cover a given point. -/
theorem finite_below (y : Point D k n) : {x : Point D k n | x.val ⊆ y.val}.Finite := by
  have hi : Injective (val (D := D) (k := k) (n := n)) := fun _ _ h ↦ Point.ext h
  refine (y.val.powerset.finite_toSet.preimage hi.injOn).subset ?_
  exact fun _ h ↦ Finset.mem_powerset.mpr h

/-- Shrink one neighbourhood at each point into the star of that point. -/
theorem metacompact : MetacompactSpace (Point D k n) := by
  constructor
  intro U ho hc
  choose u hu hx using fun x : Point D k n ↦ mem_sUnion.mp (hc.symm ▸ mem_univ x)
  let v (x : Point D k n) := u x ∩ star x.val
  refine ⟨range v, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (ho _ (hu x)).inter (clopen _).isOpen
  · intro x
    exact mem_sUnion.mpr ⟨_, mem_range_self x, hx x, Finset.Subset.refl _⟩
  · intro y
    let f (x : Point D k n) : range v := ⟨_, mem_range_self x⟩
    refine ((finite_below y).image f).subset ?_
    rintro ⟨_, x, rfl⟩ h
    exact ⟨x, h.2, rfl⟩
  rintro _ ⟨x, rfl⟩
  exact ⟨_, hu x, inter_subset_left⟩

end Point

end TopologyByExample.FiniteLevels
