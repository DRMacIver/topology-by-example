/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionProjections
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Meagre orbits and meagre spaces of repetitions

The countably many open projections pull back a single meagre orbit
to a cover by meagre subsets. In a connected nontrivial T₁ space a
point fixed by every homeomorphism supplies such an orbit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X]

/-- The action has an orbit that is meagre in the original topology. -/
def HasMeagreOrbit (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ q : Orbit X, IsMeagre (orbit ⁻¹' {q})

/-- A meagre orbit suffices to make the entire repetition space meagre. -/
theorem meagre (h : HasMeagreOrbit X) : IsMeagre (univ : Set (Space X)) := by
  obtain ⟨q, hq⟩ := h
  let A (n : ℕ) := project n ⁻¹' (orbit (X := X) ⁻¹' {q})
  have hm (n : ℕ) : IsMeagre (A n) :=
    hq.preimage_of_isOpenMap (continuous_project n) (open_project n)
  refine (isMeagre_iUnion hm).mono fun x _ ↦ ?_
  obtain ⟨n, hn⟩ := (x.property q).nonempty
  exact mem_iUnion.mpr ⟨n, hn⟩

/-- A point fixed by all homeomorphisms of a nontrivial space witnesses
the failure of homogeneity. -/
theorem not_homogeneous_of_fixed [Nontrivial X] {a : X} (ha : ∀ e : X ≃ₜ X, e a = a) :
    ¬ HomogeneousSpace X := by
  intro h
  obtain ⟨b, hb⟩ := exists_ne a
  obtain ⟨e, he⟩ := h.out a b
  exact hb (he.symm.trans (ha e))

/-- In a connected, nontrivial T₁ space the singleton orbit is nowhere dense. -/
theorem meagreOrbit_of_fixed [Nontrivial X] [T1Space X] [PreconnectedSpace X]
    {a : X} (ha : ∀ e : X ≃ₜ X, e a = a) : HasMeagreOrbit X := by
  refine ⟨orbit a, ?_⟩
  have he : orbit ⁻¹' {orbit a} = {a} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr rfl)
    intro x hx
    obtain ⟨e, h⟩ := orbit_eq_iff.mp (show orbit a = orbit x from Eq.symm hx)
    exact h.symm.trans (ha e)
  rw [he]
  apply IsNowhereDense.isMeagre
  rw [isClosed_singleton.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro x hx
  have h : interior {a} = {a} :=
    Subset.antisymm interior_subset (singleton_subset_iff.mpr
      ((show x = a from interior_subset hx) ▸ hx))
  have hoop : IsOpen ({a} : Set X) := h ▸ isOpen_interior
  have hu := IsClopen.eq_univ ⟨isClosed_singleton, hoop⟩ (singleton_nonempty a)
  obtain ⟨b, hb⟩ := exists_ne a
  exact hb (show b ∈ ({a} : Set X) from hu.symm ▸ mem_univ b)

end TopologyByExample.OrbitRepetition
