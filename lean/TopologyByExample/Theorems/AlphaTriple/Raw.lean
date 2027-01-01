/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Model
public import TopologyByExample.Theorems.AlphaTestBase
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Corner topologies with an arbitrary family of tests

At the two ends of the classification we do not use an α₄ plan.
With no tests this is an ordinary converging sequence. Extra tests may
destroy α₄, but the corner topology stays Fréchet–Urysohn throughout.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Alpha.Triple

open TopologyByExample.Alpha.Matrix Timing

/-- The underlying topological requirements, without imposing anything
on powers of the space. -/
structure Ground {X : Type} [TopologicalSpace X] (x : X) : Prop where
  /-- The space is countable. -/
  countable : Countable X
  /-- Distinct points admit disjoint neighbourhoods. -/
  hausdorff : T2Space X
  /-- The distinguished point is nonisolated. -/
  almostDiscrete : AlmostDiscreteSpace X
  /-- Every other point is isolated. -/
  isolated : ∀ y ≠ x, IsOpen ({y} : Set X)
  /-- Every closure point can be approached by a sequence. -/
  frechet : FrechetUrysohnSpace X

/-- Forget the extra property of the power. -/
theorem ground_of_model {X : Type} [TopologicalSpace X] {x : X} (h : Model x) : Ground x :=
  ⟨h.countable, h.hausdorff, h.almostDiscrete, h.isolated, h.frechet⟩

namespace Raw

/-- The matrix topology for a set of tests without a prescribed plan. -/
def Point (_tests : Set (Set D)) := D

variable (tests : Set (Set D))

instance : TopologicalSpace (Point tests) := grid tests
instance : Countable (Point tests) := inferInstanceAs (Countable D)

/-- The corner of this matrix. -/
abbrev origin : Point tests := (0, 0)

/-- All sets avoiding the tests converge, and only those do. -/
theorem converges (A : Set D) : Converges (origin tests) A ↔ Avoids tests A :=
  converges_iff tests A

/-- If the tests are row-finite the standard array converges. -/
theorem rows (hr : ∀ i, Avoids tests (row i)) : Rows (origin tests) row :=
  fun i ↦ ⟨to_countable _, row_infinite _, (converges tests _).mpr (hr i)⟩

/-- All the required properties hold if the tests are row-finite. -/
theorem ground (hr : ∀ i, Avoids tests (row i)) : Ground (origin tests) := by
  have h₁ : T1Space (Point tests) := by
    refine ⟨fun {x} ↦ isOpen_compl_iff.mp ?_⟩
    intro _ A _
    exact (finite_singleton x).subset fun y hy ↦ not_not.mp hy.2
  have ho (x : Point tests) (h : x ≠ origin tests) : IsOpen {x} :=
    fun he ↦ (h he.symm).elim
  refine ⟨inferInstance, ?_, ⟨origin tests, ?_, ho⟩, ho,
    frechet_of_converging_sets ((0, 0) : D) (Avoids tests) fun _ ↦ Iff.rfl⟩
  · constructor
    intro x y h
    by_cases hx : x = origin tests
    · exact ⟨{y}ᶜ, {y}, isClosed_singleton.isOpen_compl, ho _ (fun e ↦ h (hx.trans e.symm)),
        h, rfl, disjoint_compl_left⟩
    exact ⟨{x}, {x}ᶜ, ho _ hx, isClosed_singleton.isOpen_compl, rfl, h.symm, disjoint_compl_right⟩
  intro h
  have hs := rows tests hr 0
  exact hs.2.1 ((hs.2.2 _ (h.mem_nhds rfl)).of_sdiff (finite_singleton _))

/-- For the empty test family the entire ground set converges. -/
theorem all_converge : Converges (origin ∅) univ :=
  (converges ∅ _).mpr fun _ h ↦ h.elim

/-- The empty-test case has strongly Fréchet–Urysohn countable power. -/
theorem full_model : Model (origin ∅) := by
  have h := ground ∅ fun _ _ h ↦ h.elim
  have : FrechetUrysohnSpace (Point ∅) := h.frechet
  have h₁ : FirstCountableTopology (Point ∅) := by
    constructor
    intro x
    by_cases hx : x = origin ∅
    · subst x
      apply countable_first_iff_countablyTested.mpr
      exact ⟨fun _ ↦ ∅, fun A _ ↦ ⟨fun _ _ ↦ by simp,
        fun _ ↦ all_converge.subset (subset_univ A)⟩⟩
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (h.isolated x hx)]
    infer_instance
  exact ⟨h.countable, h.hausdorff, h.almostDiscrete, h.isolated, h.frechet,
    StronglyFrechetUrysohn.countable_power inferInstance⟩

end Raw

end TopologyByExample.Alpha.Triple
