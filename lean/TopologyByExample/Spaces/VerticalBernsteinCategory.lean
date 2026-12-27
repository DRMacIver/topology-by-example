/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinResidual

/-!
# Baireness of vertical sections

A sequence of dense open sets has dense intersection in each generic Bernstein fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

variable {X : Set V} {S : Set ℂ}

theorem section_baire (h : Bernstein X) :
    BaireSpace (sectionSet X S) ↔ BaireSpace S := by
  constructor
  · intro _
    constructor
    intro O ho hd
    have hv (n : ℕ) : Dense (project (X := X) ⁻¹' O n) := by
      refine dense_iff_inter_open.mpr fun T ht hn ↦ ?_
      obtain ⟨_, ⟨y, hy, rfl⟩, hh⟩ :=
        (hd n).inter_open_nonempty _ (open_project h _ ht) (hn.image project)
      exact ⟨y, hy, hh⟩
    have hf := dense_iInter_of_isOpen (fun n ↦ (ho n).preimage continuous_project) hv
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨x, hx, hh⟩ := hf.inter_open_nonempty _ (hu.preimage continuous_project)
      (hn.preimage (onto_project h))
    exact ⟨_, hx, mem_iInter.mpr fun n ↦ mem_iInter.mp hh n⟩
  · intro _
    constructor
    intro O ho hd
    have hf : ∀ᶠ z in residual S, ∀ n : ℕ, Dense (into z ⁻¹' O n) :=
      eventually_countable_forall.mpr fun n ↦ residual_dense h (ho n) (hd n)
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨z, ⟨x, hx, he⟩, hz⟩ := (dense_of_mem_residual hf).inter_open_nonempty _
      (open_project h _ hu) (hn.image project)
    obtain ⟨v, rfl⟩ := in_fibre x he
    have : PerfectSpace Tail := perfectSpace_of_module ℝ _
    have := (fibre_bernstein h z.val).baire
    have hm := dense_iInter_of_isOpen (fun n ↦ (ho n).preimage (continuous_into z)) hz
    obtain ⟨u, hu, hh⟩ := hm.inter_open_nonempty _ (hu.preimage (continuous_into z)) ⟨v, hx⟩
    exact ⟨into z u, hu, mem_iInter.mpr fun n ↦ mem_iInter.mp hh n⟩

end TopologyByExample.VerticalBernstein
