/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinProjection

/-!
# Closed partitions descend to the base

The label is constant in every fibre. Openness of the projection reflects
closedness of each label class.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein RadialMore

variable {X : Set V} {S : Set ℂ}

theorem project_closed (h : Bernstein X) (A : Set S)
    (hc : IsClosed (project (X := X) ⁻¹' A)) : IsClosed A := by
  have ho := open_project h _ hc.isOpen_compl
  rw [← preimage_compl, image_preimage_eq _ (onto_project h)] at ho
  exact isOpen_compl_iff.mp ho

theorem section_sigma (h : Bernstein X) :
    SigmaConnected (sectionSet X S) ↔ SigmaConnected S := by
  constructor
  · intro hc
    constructor
    intro f hf x y
    obtain ⟨u, rfl⟩ := onto_project h x
    obtain ⟨v, rfl⟩ := onto_project h y
    exact hc.out (f ∘ project) (fun n ↦ (hf n).preimage continuous_project) u v
  · intro hc
    constructor
    intro f hf x y
    have ho := onto_project (S := S) h
    choose k hk using ho
    let g := f ∘ k
    have he (z : sectionSet X S) : g (project z) = f z := by
      obtain ⟨v, hv⟩ := in_fibre _ (hk (project z))
      have h' := (fibre_sigma h z.val.1).out (f ∘ into (project z))
        (fun n ↦ (hf n).preimage (continuous_into (project z))) v ⟨z.val.2, z.property.1⟩
      exact (congrArg f hv.symm).trans h'
    have hg (n : ℕ) : IsClosed {z | g z = n} := by
      apply project_closed h
      convert hf n using 1
      ext z
      exact iff_of_eq (congrArg (fun m ↦ m = n) (he z))
    exact (he x).symm.trans ((hc.out g hg _ _).trans (he y))

end TopologyByExample.VerticalBernstein
