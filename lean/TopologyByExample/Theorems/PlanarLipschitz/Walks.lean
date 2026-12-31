/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Covers
import Mathlib.Tactic.Linarith

/-!
# Lengths of walks through a connected open cover

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {ι : Type*} {K : Set ℂ} {f : ℂ → ℂ} {U : ι → Set ℂ} {d : ι → ℝ}
  {p : ℂ} {n : ℕ} {v : ℕ → ι}

/-- A walk starting at a specified point lies inside the ball whose
radius is the sum of strict diameter bounds on the visited sets. -/
private theorem walk_span (hc : ∀ i, IsPreconnected (U i))
    (hd : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, dist x y < d i)
    (hp : p ∈ U (v 0)) (hw : ∀ k < n, (U (v k) ∩ U (v (k + 1))).Nonempty) :
    ∃ S ⊆ ⋃ i, U i, IsPreconnected S ∧ p ∈ S ∧ U (v n) ⊆ S ∧
      S ⊆ ball p (∑ k ∈ Finset.range (n + 1), d (v k)) := by
  induction n with
  | zero =>
    refine ⟨U (v 0), subset_iUnion U _, hc _, hp, Subset.refl _, ?_⟩
    simpa only [zero_add, Finset.sum_range_one] using
      (show U (v 0) ⊆ ball p (d (v 0)) from fun _ h ↦ mem_ball.mpr (hd _ _ h _ hp))
  | succ n ih =>
    obtain ⟨S, hs, hc', hp', hlast, hball⟩ := ih fun k hk ↦ hw k (Nat.lt_succ_of_lt hk)
    obtain ⟨z, hz, hz'⟩ := hw n (Nat.lt_succ_self _)
    have hpos : 0 < d (v (n + 1)) := by simpa only [dist_self] using hd _ _ hz' _ hz'
    refine ⟨S ∪ U (v (n + 1)), union_subset hs (subset_iUnion U _),
      hc'.union _ (hlast hz) hz' (hc _), Or.inl hp', subset_union_right, ?_⟩
    rw [Finset.sum_range_succ]
    rintro w (hw | hw)
    · exact mem_ball.mpr (by linarith [mem_ball.mp (hball hw)])
    exact mem_ball.mpr (by
      linarith [hd _ _ hw _ hz', mem_ball.mp (hball (hlast hz)), dist_triangle w z p])

/-- Some overlapping pair of cells has images which cannot be joined
by any walk of small total diameter. Each cell only needs one sample
point of the continuum. -/
theorem Displacement.walk_obstruction (D : Displacement K f)
    (hcov : K ⊆ ⋃ i, U i) (ho : ∀ i, IsOpen (U i)) (hc : ∀ i, IsPreconnected (U i))
    (hd : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, dist x y < d i) (hr : ∀ i, d i ≤ D.R)
    (s : ι → ℂ) (hs : ∀ i, s i ∈ K ∩ U i) :
    ∃ i j, (U i ∩ U j).Nonempty ∧
      ∀ (n : ℕ) (v : ℕ → ι), f (s i) ∈ U (v 0) → f (s j) ∈ U (v n) →
        (∀ k < n, (U (v k) ∩ U (v (k + 1))).Nonempty) →
          D.a / 2 < ∑ k ∈ Finset.range (n + 1), d (v k) := by
  let V (x : ℂ) := ⋃ i, ⋃ (_ : s i = x), U i
  have h₁ (x) (_ : x ∈ K) : IsOpen (V x) :=
    isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i
  have h₂ (x) (_ : x ∈ K) : V x ⊆ ball x D.R := by
    intro w hw
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp hw
    exact mem_ball.mpr ((hd i _ hi _ (hs i).2).trans_le (hr i))
  have h₃ (z) (hz : z ∈ ⋃ i, U i) : ∃ x ∈ K, z ∈ V x := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact ⟨s i, (hs i).1, mem_iUnion₂.mpr ⟨i, rfl, hi⟩⟩
  obtain ⟨x, _, y, _, ⟨z, hx, hy⟩, hno, _⟩ :=
    D.cover_obstruction (isOpen_iUnion ho) hcov h₁ h₂ h₃
  obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp hx
  obtain ⟨j, rfl, hj⟩ := mem_iUnion₂.mp hy
  refine ⟨i, j, ⟨z, hi, hj⟩, ?_⟩
  intro n v hp hq hw
  by_contra! hb
  obtain ⟨S, hsub, hconn, hp', hlast, hball⟩ := walk_span hc hd hp hw
  exact hno (joined_open ((isOpen_iUnion ho).inter isOpen_ball)
    (subset_inter hsub (hball.trans (ball_subset_ball hb))) hconn hp' (hlast hq))

end TopologyByExample.PlanarLipschitz
