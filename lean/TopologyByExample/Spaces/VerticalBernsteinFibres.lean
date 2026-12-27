/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinResult

/-!
# Sections by the first coordinate

Each full fibre meets a Bernstein colour in a dense Bernstein set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

/-- The fibre trace in the last two coordinates. -/
def fibre (X : Set V) (z : ℂ) : Set Tail := Prod.mk z ⁻¹' X

/-- Retain those fibres whose first coordinate belongs to S. -/
def sectionSet (X : Set V) (S : Set ℂ) : Set V := {p | p ∈ X ∧ p.1 ∈ S}

variable {X : Set V}

theorem fibre_bernstein (h : Bernstein X) (z : ℂ) : Bernstein (fibre X z) :=
  h.preimage (continuous_const.prodMk continuous_id) (fun _ _ he ↦ congrArg Prod.snd he)

theorem fibre_dense (h : Bernstein X) (z : ℂ) : Dense (fibre X z) := by
  have : PerfectSpace Tail := perfectSpace_of_module ℝ _
  exact (fibre_bernstein h z).dense

theorem fibre_surjective (h : Bernstein X) (z : ℂ) :
    ∃ x ∈ X, x.1 = z := by
  obtain ⟨v, hv⟩ := (fibre_dense h z).nonempty
  exact ⟨(z, v), hv, rfl⟩

end TopologyByExample.VerticalBernstein
