/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Countable tests around points of a dense sequence

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- Separate a chosen point from each distinct term of a sequence
using a neighbourhood with controlled closure. -/
theorem tests (p : ℕ → X) (i : ℕ) :
    ∃ U : ℕ → Set X, (∀ j, IsOpen (U j) ∧ p i ∈ U j) ∧
      ∀ j, p j ∈ closure (U j) → p j = p i := by
  have h (j : ℕ) : ∃ V : Set X, (IsOpen V ∧ p i ∈ V) ∧
      (p j ∈ closure V → p j = p i) := by
    by_cases he : p i = p j
    · exact ⟨univ, ⟨isOpen_univ, trivial⟩, fun _ ↦ he.symm⟩
    obtain ⟨U, V, hu, hv, hi, hj, hd⟩ := t2_separation he
    refine ⟨U, ⟨hu, hi⟩, fun h ↦ ?_⟩
    obtain ⟨_, ha, hb⟩ := mem_closure_iff.mp h V hv hj
    exact (disjoint_left.mp hd hb ha).elim
  choose U hu he using h
  exact ⟨U, hu, he⟩

/-- If a dense sequence sees at most one point of the closure,
removing that point leaves a nowhere dense set. -/
theorem nowhere (p : ℕ → X) (hd : DenseRange p) (i : ℕ) {A : Set X}
    (ha : ∀ j, p j ∈ closure A → p j = p i) :
    IsNowhereDense (A \ {p i}) := by
  apply isNowhereDense_iff_disjoint.mpr
  refine disjoint_left.mpr fun x hx ho ↦ ?_
  obtain ⟨j, hj, hj'⟩ := hd.exists_mem_open
    (isOpen_interior.inter isClosed_singleton.isOpen_compl)
    ⟨x, ho, hx.2⟩
  exact hj' (ha j (closure_mono sdiff_subset (interior_subset hj)))

/-- Intersecting countably many neighbourhoods of a given point
is enough to reduce to that point and a nowhere dense exception. -/
theorem shrink (p : ℕ → X) (hd : DenseRange p) :
    ∃ U : ℕ → ℕ → Set X, (∀ i j, IsOpen (U i j) ∧ p i ∈ U i j) ∧
      ∀ i, IsNowhereDense ((⋂ j, U i j) \ {p i}) := by
  choose U hu he using tests p
  exact ⟨U, hu, fun i ↦ nowhere p hd i fun j hj ↦ he i j
    (closure_mono (iInter_subset _ _) hj)⟩

end TopologyByExample.NodecDensity
