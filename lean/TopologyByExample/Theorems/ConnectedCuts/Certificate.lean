/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ClosedTests
public import Mathlib.Order.WellFounded

/-!
# Well-founded certificates of component separation

A test only needs to be valid at points surviving all earlier tests.
Well-founded induction shows that every point connected to the
designated point passes every test. No linearity assumption is needed
for this implication.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

variable {X ι : Type*}

/-- Points of the original subspace that have passed all prior tests. -/
def before (Y : Set X) (R : ι → ι → Prop) (p : ι → Set X × Set X) (i : ι) : Set X :=
  {z | z ∈ Y ∧ ∀ j, R j i → z ∈ (p j).1}

variable [TopologicalSpace X] {Y : Set X} {x y : X}
  {R : ι → ι → Prop} {p : ι → Set X × Set X}

/-- A system of valid tests, with no infinite descending chain. -/
structure System (Y : Set X) (x : X) (R : ι → ι → Prop) (p : ι → Set X × Set X) : Prop where
  wf : WellFounded R
  test (i : ι) : Test x (before Y R p i) (p i)

/-- The system separates the given point from another one. -/
def Certificate (Y : Set X) (x y : X) (R : ι → ι → Prop) (p : ι → Set X × Set X) : Prop :=
  System Y x R p ∧ ∃ i, y ∉ (p i).1

theorem System.kept (h : System Y x R p) (hx : x ∈ Y) (i : ι) :
    x ∈ before Y R p i := ⟨hx, fun j _ ↦ (h.test j).keep⟩

theorem System.relative_closed (h : System Y x R p) (i : ι) :
    IsClosed (Subtype.val ⁻¹' before Y R p i : Set Y) := by
  have he : (Subtype.val ⁻¹' before Y R p i : Set Y) =
      ⋂ j, ⋂ _ : R j i, Subtype.val ⁻¹' (p j).1 := by
    ext z
    simp only [mem_iInter, mem_preimage, before, mem_ofPred_eq, z.property, true_and]
  rw [he]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    (h.test j).left.preimage continuous_subtypeVal

theorem System.survives (h : System Y x R p) (hx : x ∈ Y) (i : ι) :
    connectedComponentIn Y x ⊆ (p i).1 := by
  induction i using h.wf.induction with
  | h i ih =>
    exact (h.test i).survives isPreconnected_connectedComponentIn
      (fun _ hy ↦ ⟨connectedComponentIn_subset Y x hy, fun j hj ↦ ih j hj hy⟩)
      (mem_connectedComponentIn hx)

theorem System.component_subset (h : System Y x R p) (hx : x ∈ Y) (i : ι) :
    connectedComponentIn Y x ⊆ before Y R p i := fun _ hy ↦
  ⟨connectedComponentIn_subset Y x hy, fun j _ ↦ h.survives hx j hy⟩

theorem Certificate.separates (h : Certificate Y x y R p) (hx : x ∈ Y) :
    y ∉ connectedComponentIn Y x := by
  obtain ⟨i, hi⟩ := h.2
  exact fun hy ↦ hi (h.1.survives hx i hy)

end Components

end TopologyByExample.ConnectedCuts
