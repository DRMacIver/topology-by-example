/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsPlans
import all TopologyByExample.Theorems.AlphaProductsPlans
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# One stage of a construction by almost disjoint matrix tests

The tests themselves have finite traces on each row, so we may include
all old tests among the small sets to protect. For an amalgamation at
a point only tests missing the point matter. A further type of request
preserves witnesses for the Fréchet property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Alpha.NoethMatrix

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

/-- We ask that every set meeting all rows finitely lie in the ideal. -/
def Suitable (p : Plan) : Prop :=
  ∀ S, (∀ n, (row n ∩ S).Finite) → p.small S

private theorem allowed_sparse (a b : Bool) (S : Set D) (hs : ∀ n, (row n ∩ S).Finite) :
    allowed a b S := by
  have he : {n | ¬low (along n) b (row n ∩ S)} = ∅ := by
    refine eq_empty_of_forall_notMem fun n hn ↦ hn ?_
    cases b
    · exact hs n
    exact finite_low (hs n)
  rw [allowed, he]
  exact low_empty

theorem suitable_half : Suitable half := allowed_sparse true true

theorem suitable_two : Suitable two := allowed_sparse false true

/-- The tests missing the proposed limit restrict the set. -/
def Passes {I : Type} (F : I → Set D) (x : D) (A : Set D) : Prop :=
  ∀ i, x ∉ F i → (A ∩ F i).Finite

/-- A witness with finite trace on every old test. -/
def Free {I : Type} (F : I → Set D) (S W : Set D) : Prop :=
  W ⊆ S ∧ W.Infinite ∧ ∀ i, (W ∩ F i).Finite

/-- An amalgamation request or a request to protect a free set. -/
abbrev Task := Option D × (ℕ → Set D)

/-- A promised set and a new test. One or both may be empty. -/
structure Step (p : Plan) where
  /-- A witness that future tests must meet finitely. -/
  keep : Set D
  /-- The closed set added at this stage. -/
  test : Set D
  small : p.small keep
  rows : ∀ n, (row n ∩ test).Finite
  orth : (keep ∩ test).Finite

variable (p : Plan)

/-- A stage must respect all earlier promises, keep its test almost
disjoint from earlier tests, and settle its own request. -/
def Works {I : Type} (old : I → Step p) (t : Step p) (d : Task) : Prop :=
  (∀ j, ((old j).keep ∩ t.test).Finite ∧ ((old j).test ∩ t.test).Finite) ∧
  match d with
  | (none, s) =>
    (∃ W, p.small W ∧ Free (fun i ↦ (old i).test) (s 0) W) →
      Free (fun i ↦ (old i).test) (s 0) t.keep
  | (some x, s) =>
    (¬p.small (s 0) → x ∉ t.test ∧ (s 0 ∩ t.test).Infinite) ∧
    (p.small (s 0) → Eligible p.yes s →
      (∀ n, Passes (fun i ↦ (old i).test) x (s n)) →
      t.keep ⊆ ⋃ n, s n ∧ t.keep.Infinite ∧ Captures s t.keep p.yes ∧
        Passes (fun i ↦ (old i).test) x t.keep)

/-- The next step can be taken as long as there have been fewer than
𝔭 previous steps. -/
theorem next_step (hp : Suitable p) {I : Type} (hi : #I < pseudoIntersectionNumber)
    (old : I → Step p) (d : Task) : ∃ t, Works p old t d := by
  classical
  let F := fun i ↦ (old i).test
  have he : p.small ∅ := Matrix.empty p
  rcases d with ⟨(_ | x), s⟩
  · by_cases h : ∃ W, p.small W ∧ Free F (s 0) W
    · obtain ⟨W, hs, hw⟩ := h
      exact ⟨⟨W, ∅, hs, by simp, by simp⟩, by simp, fun _ ↦ hw⟩
    exact ⟨⟨∅, ∅, he, by simp, by simp⟩, by simp, fun h' ↦ (h h').elim⟩
  by_cases hs : p.small (s 0)
  · by_cases h : Eligible p.yes s ∧ ∀ n, Passes F x (s n)
    · let G (i) := if x ∈ F i then ∅ else F i
      have hg (n i) : (s n ∩ G i).Finite := by
        unfold G
        split_ifs with hm
        · simp
        exact h.2 n i hm
      obtain ⟨A, ha, hI, hS, hc, ho⟩ := PowerMatrices.permit p hi G h.1 hg
      refine ⟨⟨A, ∅, hS, by simp, by simp⟩, by simp, fun hn ↦ (hn hs).elim,
        fun _ _ _ ↦ ⟨ha, hI, hc, ?_⟩⟩
      intro i hn
      simpa only [G, ite_eq_right (show x ∉ F i from hn)] using ho i
    exact ⟨⟨∅, ∅, he, by simp, by simp⟩, by simp, fun hn ↦ (hn hs).elim,
      fun _ h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩
  let G i := (old i).keep ∪ (old i).test
  have hg (i) : p.small (G i) := p.union (old i).small (hp _ (old i).rows)
  obtain ⟨B, hb, hr, ho⟩ := PowerMatrices.forbid p hi G hg hs
  refine ⟨⟨∅, B \ {x}, he, fun n ↦ (hr n).subset
    (inter_subset_inter Subset.rfl sdiff_subset), by simp⟩, fun i ↦ ?_,
    fun _ ↦ ⟨fun h ↦ h.2 rfl, ?_⟩, fun h ↦ (hs h).elim⟩
  · exact ⟨(ho i).subset (inter_subset_inter subset_union_left sdiff_subset),
      (ho i).subset (inter_subset_inter subset_union_right sdiff_subset)⟩
  refine (hb.sdiff (finite_singleton x)).mono ?_
  exact fun _ h ↦ ⟨h.1.1, h.1.2, h.2⟩

end TopologyByExample.Alpha.NoethMatrix
