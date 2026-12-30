/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Plan

/-!
# Scheduling clopen cuts in a well-ordered family of coordinates

At each stage the previous coordinates determine whether the
requested pair is eligible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable [LinearOrder J] [WellFoundedLT J]

open scoped Classical in
/-- Place an eligible cut using one reserved bit. -/
def adjust (p : Set X × Set X) (r : X → Bool) (x : X) : Bool :=
  decide (x ∈ p.1 ∨ (x ∈ p.2 ∧ r x = true))

variable (a : I → X → Bool) (r : J → X → Bool) (s : J → Set X × Set X)

/-- Recursively determine the new tests. -/
def activate : J → X → Bool :=
  wellFounded_lt.fix (C := fun _ : J ↦ X → Bool) fun j prev ↦
    let earlier := fun k ↦ if h : k < j then prev k h else fun _ ↦ false
    adjust (requestAt (stage a earlier (Iio j)) (s j)) (r j)

/-- Each step tests the eligibility of the request against exactly
the earlier coordinates. -/
theorem activate_eq (j : J) :
    activate a r s j =
      adjust (requestAt (stage a (activate a r s) (Iio j)) (s j)) (r j) := by
  let earlier := fun k ↦ if _ : k < j then activate a r s k else fun _ ↦ false
  have he : EqOn earlier (activate a r s) (Iio j) := fun _ hk ↦ dite_eq_left hk
  rw [← stage_congr a he]
  unfold activate
  rw [WellFounded.fix_eq]
  rfl

/-- The scheduled tests satisfy the rules of a plan. -/
def build : Plan I J X where
  initial := a
  raw := r
  bit := activate a r s
  region j := (requestAt (stage a (activate a r s) (Iio j)) (s j)).2
  exceptional j := (requestAt (stage a (activate a r s) (Iio j)) (s j)).1
  open_region j := (eligible_request _ _).2.1
  thin j := (eligible_request _ _).1
  inside j := (eligible_request _ _).2.2
  rule j x := by rw [activate_eq]; simp only [adjust, decide_eq_true_eq]

/-- A single eligible stage supplies a clopen neighbourhood in the
final topology. -/
theorem serve {j : J} (h : Eligible ((build a r s).topology (Iio j)) (s j)) :
    ∃ C : Set X, @IsClopen X ((build a r s).topology univ) C ∧
      (s j).1 ⊆ C ∧ C ⊆ (s j).2 := by
  let D := build a r s
  have he : requestAt (D.topology (Iio j)) (s j) = s j := by
    rw [requestAt, ite_eq_left h]
  refine ⟨_,coordinate_clopen a D.bit univ j (mem_univ _),fun x hx ↦ ?_,fun x hx ↦ ?_⟩
  · apply (D.rule j x).mpr
    left
    exact (congrArg Prod.fst he).symm.subset hx
  exact (congrArg Prod.snd he).subset (D.mem_region hx)

end TopologyByExample.ColourGraph
