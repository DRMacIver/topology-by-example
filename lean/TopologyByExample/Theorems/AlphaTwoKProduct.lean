/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Nonarchimedean.Basic
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Order.Filter.AtTopBot.Finset

/-!
# Open subgroups in products of discrete groups

For an initial topology given by homomorphisms into discrete groups,
finite intersections of kernels form a neighbourhood base at zero.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactTails

universe u


variable {G : Type u} [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
  {D I : Type*} [AddGroup D] [TopologicalSpace D] [DiscreteTopology D]

/-- The topology induced by a homomorphism to a power of a discrete group
has a base of open subgroups at zero. -/
theorem of_product (f : G →+ (I → D)) (hf : IsInducing f) : NonarchimedeanAddGroup G where
  is_nonarchimedean := by
    intro U hu
    classical
    let H (s : Finset I) : AddSubgroup G :=
      { carrier := {x | ∀ i ∈ s, f x i = 0}
        zero_mem' := by simp
        add_mem' := fun {x y} hx hy i hi ↦ by simp [map_add, hx i hi, hy i hi]
        neg_mem' := fun {x} hx i hi ↦ by simp [map_neg, hx i hi] }
    have ho (s) : IsOpen (H s : Set G) := by
      apply (H s).isOpen_of_mem_nhds (g := 0)
      exact (eventually_all_finite s.finite_toSet).mpr fun i _ ↦ by
        have h := (continuous_apply i |>.comp hf.continuous).tendsto 0
        simpa [nhds_discrete, tendsto_pure] using h
    by_contra h
    have bad (s) : ∃ x ∈ H s, x ∉ U := not_subset.mp fun hs ↦ h ⟨⟨H s, ho s⟩, hs⟩
    choose x hx hu' using bad
    have ht : Tendsto x atTop (𝓝 0) := by
      rw [hf.tendsto_nhds_iff, tendsto_pi_nhds]
      simp only [map_zero, Pi.zero_apply, nhds_discrete, tendsto_pure]
      exact fun i ↦ (eventually_finset_mem_atTop i).mono fun s hi ↦ hx s i hi
    obtain ⟨s, hs⟩ := (ht.eventually hu).exists
    exact hu' s hs

end TopologyByExample.Alpha.CompactTails
