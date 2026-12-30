/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Fixed
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CountableSpread

/-!
# Counting homogeneous orbits

An isolated point makes an orbit discrete. Thus, in spaces
of countable spread, an uncountable set meeting only such orbits
already witnesses uncountably many orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Invariance

open Circles Bands

variable {Y : Type*} [TopologicalSpace Y]

/-- The orbit under all homeomorphisms. -/
def orbit (y : Y) : Set Y := {z | ∃ e : Y ≃ₜ Y, e y = z}

theorem orbit_discrete {y : Y} (h : ∃ z ∈ orbit y, ∃ U ∈ 𝓝 z, U ∩ orbit y ⊆ {z}) :
    IsDiscrete (orbit y) := by
  obtain ⟨z, ⟨e, rfl⟩, U, hu, hs⟩ := h
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨f, rfl⟩
  let g := f.symm.trans e
  have he : g (f y) = e y := by simp [g]
  refine ⟨g ⁻¹' interior U, isOpen_interior.preimage g.continuous, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨show g (f y) ∈ interior U from
      he.symm ▸ mem_interior_iff_mem_nhds.mpr hu, f, rfl⟩)⟩
  rintro _ ⟨hw, k, rfl⟩
  exact g.injective ((show g (k y) = e y from hs
    ⟨interior_subset hw, k.trans g, rfl⟩).trans he.symm)

theorem uncountable_orbits {S : Set Y} (hu : ¬S.Countable)
    (hc : ∀ y ∈ S, (orbit y).Countable) : ¬Countable (Quotient (homeoOrbitSetoid Y)) := by
  intro hq
  let q := Quotient.mk (homeoOrbitSetoid Y)
  have hh : ∀ z : Quotient (homeoOrbitSetoid Y), {y ∈ S | q y = z}.Countable := by
    intro z
    by_cases hz : ∃ y ∈ S, q y = z
    · obtain ⟨y, hy, rfl⟩ := hz
      exact (hc y hy).mono fun _ hx ↦ Quotient.exact hx.2.symm
    exact countable_empty.mono fun y hy ↦ (hz ⟨y, hy⟩).elim
  have hs : (⋃ z, {y ∈ S | q y = z}).Countable := countable_iUnion hh
  apply hu
  apply hs.mono
  exact fun y hy ↦ mem_iUnion.mpr ⟨q y, hy, rfl⟩

end Invariance

end TopologyByExample.HalfLineBridges
