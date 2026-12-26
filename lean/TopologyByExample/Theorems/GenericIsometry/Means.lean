/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericIsometry.Basic
public import Mathlib.Algebra.Order.BigOperators.Expect

/-!
# Embedding finite families of arrays

Use the mean of the truncated distance in each row and give the rows equal weight,
even when their lengths differ. Forming the metric on the image lets the family
have repetitions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Finset
open scoped BigOperators

namespace TopologyByExample.GenericIsometry

variable {U G : Type} [MetricSpace U] [Group G] [TopologicalSpace G]

private theorem trunc_triangle {D : ℝ} (hD : 0 < D) (x y z : U) :
    min D (dist x z) ≤ min D (dist x y) + min D (dist y z) := by
  by_cases h : D ≤ dist x y
  · rw [min_eq_left h]
    exact (min_le_left _ _).trans (le_add_of_nonneg_right (le_min hD.le dist_nonneg))
  rw [min_eq_right (not_le.mp h).le]
  by_cases k : D ≤ dist y z
  · rw [min_eq_left k]
    exact (min_le_left _ _).trans (le_add_of_nonneg_left dist_nonneg)
  rw [min_eq_right (not_le.mp k).le]
  exact (min_le_right _ _).trans (dist_triangle x y z)

/-- Realise any finite collection of arrays in a universal space with distances given by
the mean over the rows of the mean truncated distances within the rows. -/
theorem Model.exists_mean_embedding (P : Model U G) {I J : Type} [Finite I]
    [Fintype J] [Nonempty J] {L : J → Type} [∀ j, Fintype (L j)] [∀ j, Nonempty (L j)]
    {D : ℝ} (hD : 0 < D) (T : I → ∀ i, L i → U) :
    ∃ e : I → U, ∀ a b, dist (e a) (e b) = 𝔼 i, 𝔼 j, min D (dist (T a i j) (T b i j)) := by
  let m : MetricSpace (Set.range T) :=
    { dist := fun v w ↦ 𝔼 i, 𝔼 j, min D (dist (v.val i j) (w.val i j))
      dist_self := fun v ↦ by simp only [dist_self, min_eq_right hD.le, Fintype.expect_const]
      dist_comm := fun v w ↦ expect_congr rfl fun _ _ ↦ expect_congr rfl fun _ _ ↦
        congrArg (min D) (dist_comm _ _)
      dist_triangle := by
        intro v w u
        rw [← expect_add_distrib]
        refine expect_le_expect fun i _ ↦ ?_
        rw [← expect_add_distrib]
        exact expect_le_expect fun j _ ↦ trunc_triangle hD _ _ _
      eq_of_dist_eq_zero := by
        intro v w heq
        apply Subtype.ext
        funext i j
        have heq' := (expect_eq_zero_iff_of_nonneg (fun _ _ ↦ expect_nonneg fun _ _ ↦
          le_min hD.le dist_nonneg)).mp heq i (mem_univ _)
        have he := (expect_eq_zero_iff_of_nonneg (fun _ _ ↦ le_min hD.le dist_nonneg)).mp
          heq' j (mem_univ _)
        apply eq_of_dist_eq_zero
        by_contra hn
        exact (lt_min hD (lt_of_le_of_ne dist_nonneg (Ne.symm hn))).ne' he }
  obtain ⟨e, he⟩ := @P.embed (Set.range T) m (Set.finite_range T).to_subtype
  exact ⟨fun a ↦ e ⟨T a, a, rfl⟩, fun a b ↦
    @Isometry.dist_eq _ _ m.toPseudoMetricSpace _ e he ⟨T a, a, rfl⟩ ⟨T b, b, rfl⟩⟩

end TopologyByExample.GenericIsometry
