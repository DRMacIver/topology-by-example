/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarked
public import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.ArtinianInjective
import Mathlib.Tactic.TypeStar

/-!
# Homogeneity at the continuum for partition topologies

In a partition topology without isolated points, local injective
paths force each part to have at least continuum cardinality. A bound
on the size of the whole space then makes all parts equipotent. Two
parts of different infinite sizes show sharpness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.PartitionTopologySpace

/-- At most continuum many points suffice for homogeneity if local
injective paths exist and there are no isolated points. -/
theorem homogeneous_of_local_paths {Y : Type*} [TopologicalSpace Y] [PartitionTopologySpace Y]
    [LocallyInjectivelyPathConnectedSpace Y] (ho : ¬HasIsolatedPoint Y) (hk : #Y ≤ 𝔠) :
    HomogeneousSpace Y := by
  classical
  have := regular (X := Y)
  have := alexandrov (X := Y)
  have : T1Space (SeparationQuotient Y) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have : AlexandrovDiscrete (SeparationQuotient Y) := inferInstanceAs
    (AlexandrovDiscrete (Quotient (inseparableSetoid Y)))
  have : DiscreteTopology (SeparationQuotient Y) := inferInstance
  have h := IndiscreteFibres.quotient Y
  apply h.homogeneous_iff.mpr
  refine ⟨⟨fun x z ↦ ⟨⟨Equiv.swap x z, continuous_of_discreteTopology,
    continuous_of_discreteTopology⟩, Equiv.swap_apply_left x z⟩⟩, ?_⟩
  have parts (x : SeparationQuotient Y) : #{y : Y // SeparationQuotient.mk y = x} = 𝔠 := by
    apply le_antisymm ((h.fibre_le x).trans hk)
    by_contra! hs
    obtain ⟨y, hy⟩ := h.surjective x
    have h₀ := (isOpen_discrete ({x} : Set (SeparationQuotient Y))).preimage h.inducing.continuous
    have h₁ := LocallyInjectivelyPathConnectedSpace.isClopen_singleton_of_small_open h₀ hs
      (show y ∈ SeparationQuotient.mk ⁻¹' {x} from hy)
    exact ho ⟨y, h₁.2⟩
  exact fun x z ↦ (parts x).trans (parts z).symm

/-- Above the continuum one can use two unequal parts, neither of
them small. The quotient is discrete with two points. -/
theorem two_parts (κ : Cardinal.{0}) (hk : 𝔠 < κ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Nonempty (SeparationQuotient Y ≃ₜ Bool) ∧
      (∃ π : Y → Bool, IndiscreteFibres (fun x ↦ if x then κ else 𝔠) π) ∧
      PartitionTopologySpace Y ∧ #Y = κ ∧ ¬HomogeneousSpace Y ∧ ¬HasIsolatedPoint Y ∧
      LocallyInjectivelyPathConnectedSpace Y ∧ ¬HomeomorphismFixedPointProperty Y := by
  let m : Bool → Cardinal.{0} := fun x ↦ if x then κ else 𝔠
  have large (x : Bool) : 𝔠 ≤ m x := by cases x <;> simp [m, hk.le]
  have small (x : Bool) : m x ≤ κ := by cases x <;> simp [m, hk.le]
  have h₁ (x : Bool) : 1 < m x :=
    one_le_aleph0.trans_lt (aleph0_lt_continuum.trans_le (large x))
  obtain ⟨Y, t, π, h⟩ := IndiscreteFibres.exists_with_sizes m (fun x ↦ zero_lt_one.trans (h₁ x))
  have : ArtinianSpace Bool := FiniteOpens.artinian FiniteOpens.of_finite
  have : PartitionTopologySpace Bool := of_discrete
  refine ⟨Y, t, ⟨h.quotientHomeomorph⟩, ⟨π, h⟩, of_inducing h.inducing,
    (MarkedFibres.size h small ⟨true, rfl⟩).2.2 (aleph0_le_continuum.trans hk.le),
    fun k ↦ hk.ne ((h.homogeneous_iff.mp k).2 false true), ?_, ?_, ?_⟩
  · intro hai
    obtain ⟨x, -, hx⟩ := h.endpoints.1.mp hai
    exact (h₁ x).ne' hx
  · exact h.local_paths_iff.mpr fun x _ hs ↦ ((large x).not_gt hs).elim
  intro hf
  obtain ⟨x, -, hx⟩ := h.hfpp_iff.mp hf (Homeomorph.refl Bool) (fun _ ↦ rfl)
  exact (h₁ x).ne' hx

end TopologyByExample.PartitionTopologySpace
