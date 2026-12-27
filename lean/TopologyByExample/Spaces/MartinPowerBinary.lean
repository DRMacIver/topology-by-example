/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerTheorem

/-!
# Martin's axiom and Cantor cubes

On the binary factor a single test suffices. Points can be moved
by a permutation, and a singleton suffices for a local move.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal SetTheory SplitPower

/-- The unique binary coordinate on a two-point factor. -/
def binary : Tests Bool Unit where
  read x _ := x
  continuous := continuous_of_discreteTopology
  injective := fun _ _ h ↦ congrFun h ()

theorem binary_schedule : binary.Schedulable := by
  intro Z _
  refine ⟨univ, fun _ ↦ 0, subset_univ _, ⟨?_, ?_⟩, ?_⟩
  · intro x _ y _
    let e : Bool ≃ₜ Bool :=
      ⟨Equiv.swap x y, continuous_of_discreteTopology, continuous_of_discreteTopology⟩
    exact ⟨e, Equiv.swap_apply_left _ _, fun z hz ↦ (hz (mem_univ z)).elim,
      fun _ ↦ Iff.rfl⟩
  · intro x _ W hw
    refine ⟨{x}, ⟨isClosed_singleton, isOpen_discrete _⟩, rfl,
      singleton_subset_iff.mpr (mem_of_mem_nhds hw), fun y _ hy ↦ ?_⟩
    rw [mem_singleton_iff.mp hy]
    exact CanMove.refl _ _ _
  intro x _ n
  filter_upwards [(isOpen_discrete {x}).mem_nhds rfl] with y hy _ _
  exact mem_singleton_iff.mp hy

theorem binary_first {I : Type} (hi : #I = ℵ₁) (hma : MartinsAxiomKappa ℵ₁) :
    CountableDenseHomogeneousSpace (I → Bool) :=
  cdh_ma binary_schedule aleph0_lt_aleph_one.le hi.le
    (hi.le.trans (aleph_one_le_iff.mpr aleph0_lt_continuum)) hma

theorem binary_small {I : Type} (hi : #I < 𝔠) (hma : MartinsAxiomSigmaCentredFull) :
    CountableDenseHomogeneousSpace (I → Bool) :=
  below_continuum binary_schedule hi hma

end TopologyByExample.MartinPower
