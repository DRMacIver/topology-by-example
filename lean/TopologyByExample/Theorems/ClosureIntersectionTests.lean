/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureBox
import Mathlib.Tactic.TypeStar

/-!
# Products and powers with common points of closures

Test the conditions on factors via projections, and detect their failure
from a closed isolated point in a nontrivial T₁ space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Projections onto both factors are surjective in a nonempty product. -/
theorem AntiUrysohnSpace.prod_iff [Nonempty X] [Nonempty Y] :
    AntiUrysohnSpace (X × Y) ↔ AntiUrysohnSpace X ∧ AntiUrysohnSpace Y :=
  ⟨fun _ ↦ ⟨image (X := X × Y) continuous_fst Prod.fst_surjective,
      image (X := X × Y) continuous_snd Prod.snd_surjective⟩,
    fun ⟨_, _⟩ ↦ prod⟩

/-- Test superconnectedness on the nonempty factors. -/
theorem SuperconnectedSpace.prod_iff [Nonempty X] [Nonempty Y] :
    SuperconnectedSpace (X × Y) ↔ SuperconnectedSpace X ∧ SuperconnectedSpace Y :=
  ⟨fun _ ↦ ⟨image (X := X × Y) continuous_fst Prod.fst_surjective,
      image (X := X × Y) continuous_snd Prod.snd_surjective⟩,
    fun ⟨_, _⟩ ↦ prod⟩

/-- Evaluation at one index takes a power onto its base. -/
theorem AntiUrysohnSpace.power_iff (ι : Type*) [Nonempty ι] :
    AntiUrysohnSpace (ι → X) ↔ AntiUrysohnSpace X :=
  ⟨fun _ ↦ image (continuous_apply (Classical.arbitrary ι)) (fun x ↦ ⟨fun _ ↦ x, rfl⟩),
    fun _ ↦ pi⟩

/-- Superconnectedness of a power with a nonempty index set. -/
theorem SuperconnectedSpace.power_iff (ι : Type*) [Nonempty ι] :
    SuperconnectedSpace (ι → X) ↔ SuperconnectedSpace X :=
  ⟨fun _ ↦ image (continuous_apply (Classical.arbitrary ι)) (fun x ↦ ⟨fun _ ↦ x, rfl⟩),
    fun _ ↦ pi⟩

/-- In a T₁ space with an isolated point the two-set condition implies triviality. -/
theorem AntiUrysohnSpace.subsingleton_of_isolated [AntiUrysohnSpace X] [T1Space X]
    [HasIsolatedPoint X] : Subsingleton X := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  have h (y : X) : y = x := by
    by_contra hn
    obtain ⟨z, hz, ht⟩ := AntiUrysohnSpace.meet _ _ hx (singleton_nonempty x)
      isClosed_singleton.isOpen_compl ⟨y, hn⟩
    exact closure_minimal Subset.rfl hx.isClosed_compl ht
      (closure_minimal Subset.rfl isClosed_singleton hz)
  exact ⟨fun x y ↦ (h x).trans (h y).symm⟩

end TopologyByExample
