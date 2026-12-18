/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Combination
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Separating disjoint faces in Euclidean space

The difference of two disjointly supported probability vectors has sum zero and
absolute sum two. When the supports have size at most n + 1, all differences lie
in a finite union of compact subsets of coordinate subspaces. General position
excludes zero from the image of this compact set under the vertex map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped BoundedContinuousFunction

namespace TopologyByExample.EuclideanRecognition

variable {m d : ℕ}

private theorem lower_bound (w : Fin m → Fin d → ℝ)
    (hw : ∀ s : Finset (Fin m), s.card ≤ d + 1 →
      LinearIndependent ℝ (fun i : ↥s ↦ (w i.val, (1 : ℝ)))) :
    ∃ r : ℝ, 0 < r ∧ ∀ (a : Fin m → ℝ) (s : Finset (Fin m)), s.card ≤ d + 1 →
      (∀ i ∉ s, a i = 0) → (∑ i, a i) = 0 → (∑ i, |a i|) = 2 →
      r ≤ ‖∑ i, a i • w i‖ := by
  classical
  let K := {a : Fin m → ℝ | (∑ i, a i) = 0} ∩ {a : Fin m → ℝ | (∑ i, |a i|) = 2}
  have hK : IsCompact K := by
    refine (isCompact_Icc (a := fun _ : Fin m ↦ (-2 : ℝ)) (b := fun _ ↦ 2)).of_isClosed_subset
      ((isClosed_eq (by fun_prop) continuous_const).inter
        (isClosed_eq (by fun_prop) continuous_const)) ?_
    intro a ha
    have h (i : Fin m) : |a i| ≤ 2 := by
      calc
        _ ≤ ∑ j, |a j| := Finset.single_le_sum (f := fun j ↦ |a j|)
          (fun _ _ ↦ abs_nonneg _) (Finset.mem_univ _)
        _ = 2 := ha.2
    exact ⟨fun i ↦ (abs_le.mp (h i)).1, fun i ↦ (abs_le.mp (h i)).2⟩
  let S := {s : Finset (Fin m) // s.card ≤ d + 1}
  let P (s : S) := ⋂ i ∉ s.val, {a : Fin m → ℝ | a i = 0}
  have hp : IsClosed (⋃ s, P s) := isClosed_iUnion_of_finite fun _ ↦
    isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply i) continuous_const
  obtain ⟨r, hr, hl⟩ := (hK.inter_right hp).exists_forall_le'
    (f := fun a ↦ ‖∑ i, a i • w i‖) (by fun_prop) (a := 0) (by
      rintro a ⟨⟨ha, hb⟩, hp⟩
      obtain ⟨⟨s, hs⟩, hp⟩ := mem_iUnion.mp hp
      have hz (i : Fin m) (hi : i ∉ s) : a i = 0 := mem_iInter₂.mp hp i hi
      apply norm_pos_iff.mpr
      intro h
      have he : ∑ i ∈ s, a i • (w i, (1 : ℝ)) = 0 := by
        rw [Finset.sum_subset (Finset.subset_univ s) (fun i _ hi ↦ by rw [hz i hi, zero_smul])]
        exact Prod.ext (by simpa [Prod.fst_sum] using h) (by simpa [Prod.snd_sum] using ha)
      have hi : LinearIndepOn ℝ (fun i ↦ (w i, (1 : ℝ))) (s : Set (Fin m)) := hw s hs
      have az (i) : a i = 0 := by
        by_cases hh : i ∈ s
        · exact linearIndepOn_finset_iff.mp hi a he i hh
        exact hz i hh
      change ∑ i, |a i| = 2 at hb
      simp [az] at hb)
  refine ⟨r, hr, fun a s hs hz ha hb ↦ hl a ⟨⟨ha, hb⟩, ?_⟩⟩
  exact mem_iUnion.mpr ⟨⟨s, hs⟩, mem_iInter₂.mpr hz⟩

/-- A partition map with vertices in general position gives a uniform positive
separation when the two sets use disjoint families of small faces. -/
theorem separate {X : Type*} [TopologicalSpace X] {A B : Set X} {n : ℕ}
    (hd : 2 * n + 1 ≤ d) (u : Fin m → C(X, ℝ)) (w : Fin m → Fin d → ℝ)
    (hu : ∀ i x, 0 ≤ u i x) (hs : ∀ x, ∑ i, u i x = 1)
    (hc : ∀ x, (Finset.univ.filter (fun i ↦ u i x ≠ 0)).card ≤ n + 1)
    (hz : ∀ i, (∀ x ∈ A, u i x = 0) ∨ (∀ x ∈ B, u i x = 0))
    (hw : ∀ s : Finset (Fin m), s.card ≤ d + 1 →
      LinearIndependent ℝ (fun i : ↥s ↦ (w i.val, (1 : ℝ)))) :
    ∃ r : ℝ, 0 < r ∧ ∀ x ∈ A, ∀ y ∈ B,
      r ≤ dist (∑ i, u i x • w i) (∑ i, u i y • w i) := by
  obtain ⟨r, hr, hl⟩ := lower_bound w hw
  refine ⟨r, hr, fun x hx y hy ↦ ?_⟩
  let S (z : X) := Finset.univ.filter fun i ↦ u i z ≠ 0
  rw [dist_eq_norm, ← Finset.sum_sub_distrib]
  simp_rw [← sub_smul]
  apply hl _ (S x ∪ S y)
  · exact (Finset.card_union_le _ _).trans ((Nat.add_le_add (hc x) (hc y)).trans (by omega))
  · intro i hi
    have h0 : u i x = 0 ∧ u i y = 0 := by simpa [S] using hi
    exact sub_eq_zero.mpr (h0.1.trans h0.2.symm)
  · rw [Finset.sum_sub_distrib, hs, hs, sub_self]
  · have h (i) : |u i x - u i y| = u i x + u i y := by
      rcases hz i with h | h
      · simp [h x hx, abs_of_nonneg (hu i y)]
      · simp [h y hy, abs_of_nonneg (hu i x)]
    simp_rw [h, Finset.sum_add_distrib, hs]
    norm_num

/-- Approximation by a partition map only requires control on the supports. -/
theorem approximate {X : Type*} [TopologicalSpace X] (f : X →ᵇ (Fin d → ℝ))
    (u : Fin m → C(X, ℝ)) (w : Fin m → Fin d → ℝ)
    (hu : ∀ i x, 0 ≤ u i x) (hs : ∀ x, ∑ i, u i x = 1)
    {ε : ℝ} (he : 0 < ε) (hc : ∀ i x, u i x ≠ 0 → dist (f x) (w i) ≤ ε) :
    ∃ g : X →ᵇ (Fin d → ℝ), dist f g ≤ ε ∧ ∀ x, g x = ∑ i, u i x • w i := by
  let g : C(X, Fin d → ℝ) := ⟨fun x ↦ ∑ i, u i x • w i, by fun_prop⟩
  have h (x : X) : dist (f x) (g x) ≤ ε := by
    let S := Finset.univ.filter fun i ↦ u i x ≠ 0
    have h0 (i : Fin m) (hi : i ∉ S) : u i x = 0 := by simpa [S] using hi
    have h1 : ∑ i ∈ S, u i x = 1 := by
      rw [Finset.sum_subset (Finset.subset_univ _) (fun i _ hi ↦ h0 i hi), hs]
    rw [dist_comm]
    change (∑ i, u i x • w i) ∈ Metric.closedBall (f x) ε
    rw [← Finset.sum_subset (Finset.subset_univ S)
      (fun i _ hi ↦ by rw [h0 i hi, zero_smul])]
    exact (convex_closedBall (f x) ε).sum_mem (fun i _ ↦ hu i x) h1
      (fun i hi ↦ Metric.mem_closedBall.mpr
        ((dist_comm _ _).trans_le (hc i x (Finset.mem_filter.mp hi).2)))
  obtain ⟨C, hC⟩ := f.bounded
  have hb (x y : X) : dist (g x) (g y) ≤ ε + C + ε := by
    calc
      _ ≤ dist (g x) (f x) + dist (f x) (f y) + dist (f y) (g y) :=
        dist_triangle4 _ _ _ _
      _ ≤ _ := add_le_add (add_le_add ((dist_comm _ _).trans_le (h x)) (hC x y)) (h y)
  exact ⟨BoundedContinuousFunction.mkOfBound g _ hb,
    (BoundedContinuousFunction.dist_le he.le).mpr h, fun _ ↦ rfl⟩

end TopologyByExample.EuclideanRecognition
