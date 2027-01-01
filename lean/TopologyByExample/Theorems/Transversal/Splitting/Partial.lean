/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Splitting.Uniform
public import TopologyByExample.Theorems.CantorCubeSequences
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.Transversal.Character
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Partial transversals below the bounding and splitting numbers

Below the splitting number each row has an infinite subset on which
each test is constant modulo finitely many points. Below the bounding
number we can delete finitely many points in each of these subsets so
that, for each test, all sufficiently late rows are homogeneous.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal

open CardinalCharacteristics

universe u

variable {X : Type u} {L : Set (Set X)} {s : ℕ → Set X}

private theorem range_lt {I : Type u} {Y : Type} (v : I → Y) {κ : Cardinal.{0}}
    (h : #I < lift.{u} κ) : #(range v) < κ := by
  have hr := mk_range_le_lift (f := v)
  rw [lift_uzero] at hr
  exact lift_lt.mp (hr.trans_lt h)

private theorem stabilise {S : Set X} (hi : S.Infinite)
    (hl : #L < lift.{u} splittingNumber) :
    ∃ a : ℕ → X, Injective a ∧ (∀ n, a n ∈ S) ∧
      ∀ W : L, ∃ k, (∀ n ≥ k, a n ∈ W.val) ∨ (∀ n ≥ k, a n ∉ W.val) := by
  let e : ℕ → X := Subtype.val ∘ hi.natEmbedding S
  let v (W : L) := e ⁻¹' W.val
  obtain ⟨φ, hφ, hs⟩ := exists_subsequence_of_lt_splittingNumber
    (Subtype.val : range v → Set ℕ) (range_lt v hl)
  have he : Injective e := Subtype.val_injective.comp (hi.natEmbedding S).injective
  refine ⟨e ∘ φ, he.comp hφ.injective, fun n ↦ (hi.natEmbedding S (φ n)).property, fun W ↦ ?_⟩
  rcases hs ⟨v W, mem_range_self _⟩ with h | h
  · obtain ⟨k, hk⟩ := eventually_atTop.mp h
    exact ⟨k, .inl hk⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp h
  exact ⟨k, .inr hk⟩

/-- Thin arbitrary infinite rows so that for each member of the family,
all but finitely many rows are contained in it or disjoint from it. -/
theorem homogeneous_of_bounds (hb : #L < lift.{u} boundingNumber)
    (hl : #L < lift.{u} splittingNumber) (hi : ∀ i, (s i).Infinite) :
    ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
      ∀ W ∈ L, ∀ᶠ i in atTop, t i ⊆ W ∨ Disjoint (t i) W := by
  choose a ha hm hs using fun i ↦ stabilise (hi i) hl
  choose f hf using fun (W : L) i ↦ hs i W
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (range_lt f hb)
  refine ⟨fun i ↦ a i '' Ici (g i), fun i ↦ image_subset_iff.mpr fun n _ ↦ hm i n,
    fun i ↦ (Ici_infinite _).image (ha i).injOn, fun W hw ↦ ?_⟩
  refine (hg (f ⟨W, hw⟩) (mem_range_self _)).mono fun i hle ↦ ?_
  rcases hf ⟨W, hw⟩ i with h | h
  · exact .inl (image_subset_iff.mpr fun n hn ↦ h n (hle.trans hn))
  refine .inr (disjoint_left.mpr ?_)
  rintro _ ⟨n, hn, rfl⟩
  exact h n (hle.trans hn)

variable [TopologicalSpace X] {x : X} {D : Set X}

/-- One thinning suffices for all subfamilies admitting a convergent
transversal. The union of each such subfamily converges. -/
theorem TestsConvergenceOn.uniform_of_bounds (hw : TestsConvergenceOn x D L)
    (hb : #L < lift.{u} boundingNumber) (hl : #L < lift.{u} splittingNumber)
    (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D) :
    ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
      ∀ I ∈ rowIdeal .hit x t, Converges x (⋃ i ∈ I, t i) := by
  obtain ⟨t, ht, hi, hh⟩ := homogeneous_of_bounds hb hl (s := s) fun i ↦ (hs i).2.1
  exact ⟨t, ht, hi, hw.uniform_of_homogeneous hs hd her ht hh⟩

/-- A small family of tests makes all three ideals coincide after one
thinning of the rows. -/
theorem TestsConvergenceOn.coincide_of_bounds (hw : TestsConvergenceOn x D L)
    (hb : #L < lift.{u} boundingNumber) (hl : #L < lift.{u} splittingNumber)
    (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D) :
    ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
      ∀ q, rowIdeal q x t = rowIdeal .hit x t := by
  obtain ⟨t, ht, hi, hu⟩ := hw.uniform_of_bounds hb hl hs hd her
  have hr : Rows x t := fun i ↦ ⟨(hs i).1.mono (ht i), hi i, (hs i).2.2.subset (ht i)⟩
  exact ⟨t, ht, hi, coincide_of_uniform hr hu⟩

/-- The tests may be chosen separately for each countable support.
It suffices that the neighbourhoods they test recognise convergence. -/
theorem partialAt_of_tests
    (h : ∀ D : Set X, D.Countable → x ∈ D → ∃ L : Set (Set X),
      #L < lift.{u} boundingNumber ∧ #L < lift.{u} splittingNumber ∧ TestsConvergenceOn x D L) :
    PartialAt x := by
  apply partialAt_of_coincidence
  intro s hs hd
  obtain ⟨L, hb, hl, hw⟩ := h _ ((countable_iUnion fun i ↦ (hs i).1).insert x)
    (mem_insert _ _)
  obtain ⟨t, ht, hi, he⟩ := hw.coincide_of_bounds hb hl hs hd fun i ↦
    (subset_iUnion s i).trans (subset_insert _ _)
  exact ⟨t, ht, hi, he .infinite⟩

/-- The partial dichotomy follows from small families testing convergence
at every point on each countable support. -/
theorem partial_of_tests
    (h : ∀ (x : X) (D : Set X), D.Countable → x ∈ D → ∃ L : Set (Set X),
      #L < lift.{u} boundingNumber ∧ #L < lift.{u} splittingNumber ∧ TestsConvergenceOn x D L) :
    PartialTransversalDichotomy X :=
  ⟨fun x ↦ partialAt_of_tests (h x)⟩

/-- Ambient cs*-networks of size below both cardinal bounds on all
countable supports suffice for the partial transversal dichotomy. -/
theorem partial_of_small_network
    (h : ∀ (x : X) (D : Set X), D.Countable → x ∈ D → ∃ L : Set (Set X),
      #L < lift.{u} boundingNumber ∧ #L < lift.{u} splittingNumber ∧ NetworkOn x D L) :
    PartialTransversalDichotomy X := by
  refine partial_of_tests fun x D hd hx ↦ ?_
  obtain ⟨L, hb, hl, hw⟩ := h x D hd hx
  exact ⟨L, hb, hl, hw.tests⟩

end TopologyByExample.Alpha.Transversal
