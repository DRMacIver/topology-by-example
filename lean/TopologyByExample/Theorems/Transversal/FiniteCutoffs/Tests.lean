/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Fusion
public import TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.Transversal.Tests

/-!
# Local tests with labels in a Cantor power

A set must eventually satisfy countably many tail conditions.
Near each possible label it must pass a further acceptance test.
Fixing labels in some coordinates gives countably many tests for
that assignment and a closed set of centres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.FiniteCutoffs

open Paths

open ScaleSets

/-- Tests on a space of points Y labelled by a tuple of paths. -/
structure Tests (I Y : Type) where
  /-- The tuple of labels. -/
  label : Y → I → Path
  /-- The acceptance set at a coordinate and a path. -/
  accept : I → Path → Set Y
  /-- Additional countably many almost-containment conditions. -/
  tail : ℕ → Set Y

namespace Tests

variable {I Y C : Type} (T : Tests I Y)

/-- Convergence conditions for a set of points. -/
def Passes (A : Set Y) : Prop :=
  (∀ n, (A \ T.tail n).Finite) ∧
  ∀ i z, ∃ n, ∀ y ∈ A, (∀ j < n, T.label y i j = z j) → y ∈ T.accept i z

/-- A colour whose acceptance sets contain all the rows. -/
def Safe (χ : Path → C) (s : ℕ → Set Y) (c : C) : Prop :=
  ∀ i z, χ z = c → ∀ r, s r ⊆ T.accept i z

/-- The coordinates at which no path has yet been specified. -/
def free (a : Set (I × Path)) : Set I := {i | ∀ z, (i, z) ∉ a}

/-- A tuple realizing the assignment. -/
def Matches (a : Set (I × Path)) (z : I → Path) : Prop :=
  ∀ i w, (i, w) ∈ a → z i = w

/-- A common prefix neighbourhood, restricted to points that pass
the acceptance tests at all assigned paths. -/
def test (a : Set (I × Path)) (z : I → Path) (n : ℕ) : Set Y :=
  {y | ∀ i w, (i, w) ∈ a → y ∈ T.accept i w} ∩ T.label ⁻¹' prefixBox z n

/-- The matching tuples where every depth admits infinite traces
on infinitely many rows. -/
def centres (s : ℕ → Set Y) (a : Set (I × Path)) : Set (I → Path) :=
  {z | Matches a z ∧ ∀ n, Large s (T.test a z n)}

variable {T} {A B : Set Y} {s : ℕ → Set Y} {a : Set (I × Path)} {z : I → Path}

/-- Passing the tests is hereditary for subsets. -/
theorem Passes.mono (h : T.Passes A) (hb : B ⊆ A) : T.Passes B := by
  refine ⟨fun n ↦ (h.1 n).subset (sdiff_subset_sdiff_left hb), fun i z ↦ ?_⟩
  obtain ⟨n, hn⟩ := h.2 i z
  exact ⟨n, fun y hy ↦ hn y (hb hy)⟩

private theorem test_eq {w : I → Path} {n : ℕ} (hw : w ∈ prefixBox z n) :
    T.test a w n = T.test a z n := by
  have he : prefixBox w n = prefixBox z n := by
    ext x
    exact ⟨fun hx i k hk ↦ (hx i k hk).trans (hw i k hk),
      fun hx i k hk ↦ (hx i k hk).trans (hw i k hk).symm⟩
  rw [test, test, he]

variable [Finite I]

/-- For a fixed assignment, largeness at any given depth is locally
constant in the tuple of paths. -/
theorem closed_centres : IsClosed (T.centres s a) := by
  change IsClosed ({z | Matches a z} ∩ {z | ∀ n, Large s (T.test a z n)})
  apply IsClosed.inter
  · simp only [Matches, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply i) continuous_const
  simp only [ofPred_forall]
  apply isClosed_iInter
  intro n
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  apply mem_of_superset ((isOpen_prefixBox z n).mem_nhds (fun _ _ _ ↦ rfl))
  intro w hw
  change ¬Large s (T.test a w n)
  rwa [test_eq hw]

/-- Each assignment gives only countably many distinct tests. -/
theorem countable_tests : (⋃ n, range fun z ↦ T.test a z n).Countable := by
  let V := {y | ∀ i w, (i, w) ∈ a → y ∈ T.accept i w}
  refine (countable_boxes.image (fun U ↦ V ∩ T.label ⁻¹' U)).mono ?_
  intro E hE
  obtain ⟨n, z, rfl⟩ := mem_iUnion.mp hE
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self z⟩, rfl⟩

/-- At a matching limit of labels, each test is eventually satisfied. -/
theorem Passes.eventually_test (ha : T.Passes A) {x : ℕ → Y} (hx : ∀ n, x n ∈ A)
    (ht : Tendsto (T.label ∘ x) atTop (𝓝 z)) (hm : Matches a z) (m : ℕ) :
    ∀ᶠ n in atTop, x n ∈ T.test a z m := by
  have ev (i : I) : ∀ᶠ n in atTop, x n ∈ T.accept i (z i) := by
    obtain ⟨k, hk⟩ := ha.2 i (z i)
    filter_upwards [ht.eventually ((isOpen_prefixBox z k).eventually_mem
      (fun _ _ _ ↦ rfl))] with n hn
    exact hk _ (hx n) (hn i)
  filter_upwards [ht.eventually ((isOpen_prefixBox z m).eventually_mem
    (fun _ _ _ ↦ rfl)), eventually_all.mpr ev] with n hn hh
  exact ⟨fun i w hw ↦ hm i w hw ▸ hh i, hn⟩

end Tests

end TopologyByExample.Alpha.Transversal.FiniteCutoffs
