/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaPytkeev
public import TopologyByExample.Theorems.BorelSelectionBalls
import Mathlib.Topology.UrysohnsLemma

/-!
# Finite families of tests for the Pytkeev property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Metric Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- A finite family at level n tests all sets of at most n points with
values in the interval [-n,n]. Each test is small only on n small balls. -/
theorem finite_tests {f : X → ℝ} (hf : Continuous f) (n : ℕ)
    {r : ℝ} (hr : 0 < r) :
    ∃ A : Set (PointwiseFunctionSpace X ℝ), A.Finite ∧
      (∀ F : Finset X, F.card ≤ n → (∀ x ∈ F, |f x| ≤ n) →
        ∃ g ∈ A, ∀ x ∈ F, g.toFun x = 0) ∧
      ∀ g ∈ A, ∃ c : ℕ → ℝ, ∀ x, g.toFun x < 1 → ∃ j ≤ n, dist (f x) (c j) < r := by
  classical
  obtain ⟨S, -, hs, hc⟩ := (isCompact_Icc (a := -(n : ℝ)) (b := (n : ℝ))).finite_cover_balls
    (half_pos hr)
  have H (D : Finset ℝ) :
      ∃ g : PointwiseFunctionSpace X ℝ, (∀ x, (∃ y ∈ D, dist (f x) y < r / 2) →
        g.toFun x = 0) ∧ ∀ x, g.toFun x < 1 → ∃ y ∈ D, dist (f x) y < r := by
    let L := ⋃ y ∈ D, closedBall y (r / 2)
    let U := ⋃ y ∈ D, ball y r
    have hL : IsClosed L := D.finite_toSet.isClosed_biUnion fun _ _ ↦ isClosed_closedBall
    have hU : IsOpen U := isOpen_biUnion fun _ _ ↦ isOpen_ball
    have hsub : L ⊆ U := iUnion₂_mono fun _ _ ↦ closedBall_subset_ball (half_lt_self hr)
    obtain ⟨u, hu, hu', -⟩ := exists_continuous_zero_one_of_isClosed hL hU.isClosed_compl
      (disjoint_compl_right.mono_left hsub)
    refine ⟨⟨⟨u ∘ f, u.continuous.comp hf⟩⟩, ?_, fun x hx ↦ ?_⟩
    · rintro x ⟨y, hy, hxy⟩
      exact hu (mem_iUnion₂.mpr ⟨y, hy, mem_closedBall.mpr hxy.le⟩)
    have h : f x ∈ U := by
      by_contra he
      exact (ne_of_lt hx) (hu' he)
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
    exact ⟨y, hy, mem_ball.mp hxy⟩
  choose g hz hg using H
  let I := {D : Finset ℝ | D ⊆ hs.toFinset ∧ D.card ≤ n}
  have hI : I.Finite :=
    hs.toFinset.powerset.finite_toSet.subset fun D h ↦ Finset.mem_powerset.mpr h.1
  refine ⟨g '' I, hI.image _, fun F he hF ↦ ?_, ?_⟩
  · choose c hcs hcd using fun x : F ↦ mem_iUnion₂.mp (hc (abs_le.mp (hF x x.property)))
    let D := Finset.univ.image c
    refine ⟨g D, mem_image_of_mem _ (show D ∈ I from ⟨?_, ?_⟩), fun x hx ↦ hz D x ?_⟩
    · intro y hy
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hy
      exact hs.mem_toFinset.mpr (hcs x)
    · exact Finset.card_image_le.trans (by simpa using he)
    · exact ⟨c ⟨x, hx⟩, Finset.mem_image.mpr ⟨_, Finset.mem_univ _, rfl⟩,
        mem_ball.mp (hcd ⟨x, hx⟩)⟩
  rintro _ ⟨D, hD, rfl⟩
  let a (x : D) := (Fintype.equivFin D x).val
  have ha : Injective a := Fin.val_injective.comp (Fintype.equivFin D).injective
  refine ⟨extend a Subtype.val (fun _ ↦ 0), fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := hg D x hx
  let t : D := ⟨y, hy⟩
  have ht : a t < D.card := by simpa only [Fintype.card_coe] using (Fintype.equivFin D t).isLt
  exact ⟨a t, ht.le.trans hD.2, by simpa only [ha.extend_apply] using hxy⟩

end TopologyByExample.PointwiseFunctionSpace
