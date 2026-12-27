/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Vertical

/-!
# Independent horizontal tests

For a finite sequence of thresholds, the probability that every test misses
is the product of the individual failure probabilities. Appending a second
stream leaves these calculations unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

open Finset (range prod_congr mem_range prod_range_succ')

theorem avg_coordinate (n : ℕ) (p : Seed → ℝ) :
    avg (fun v ↦ p (v n)) = seedMean p := by
  induction n with
  | zero => exact avg_head p
  | succ n ih =>
    have h : Prefix (n + 1 + 1) (fun v ↦ p (v (n + 1))) :=
      fun _ _ hw ↦ congrArg p (hw _ (Nat.lt_succ_self _))
    rw [avg_push h]
    change seedMean (fun _ ↦ avg (fun v ↦ p (v n))) = _
    rw [Mean.const, ih]

theorem Mean.times {X : Type*} (m : Mean X) (f : X → ℝ) (c : ℝ) :
    m (fun x ↦ f x * c) = m f * c := by
  simp only [mul_comm _ c, m.scale]

theorem reject_prod (n : ℕ) {p : ℕ → ℝ} (hp : ∀ i, p i ∈ Icc 0 1) :
    avg (fun v ↦ ∏ i ∈ range n, (1 - cut (draw (v i)) (p i))) =
      ∏ i ∈ range n, (1 - p i) := by
  induction n generalizing p with
  | zero => simp
  | succ n ih =>
    have h : Prefix (n + 1) (fun v ↦ ∏ i ∈ range (n + 1), (1 - cut (draw (v i)) (p i))) :=
      fun v w hv ↦ prod_congr rfl fun i hi ↦ by rw [hv i (mem_range.mp hi)]
    rw [avg_push h, prod_range_succ']
    simp only [prod_range_succ', push, avg.times, seedMean.scale, seedMean.sub,
      seedMean.const, seed_cut (hp 0)]
    rw [ih (p := fun i ↦ p (i + 1)) (fun i ↦ hp _)]

/-- A horizontal probability space with a sequence of independent uniform tests. -/
structure Base where
  /-- Sample points. -/
  X : Type
  /-- Averaging operation. -/
  mean : Mean X
  /-- The threshold variables. -/
  coin : ℕ → X → ℝ
  /-- Zero thresholds never succeed. -/
  nonneg : ∀ n u, 0 ≤ coin n u
  /-- The common uniform coupling of two thresholds. -/
  diff : ∀ n (p q : ℝ), p ∈ Icc 0 1 → q ∈ Icc 0 1 →
    mean (fun u ↦ |cut (coin n u) p - cut (coin n u) q|) = |p - q|
  /-- Joint rejection probability. -/
  reject : ∀ n (p : ℕ → ℝ), (∀ i, p i ∈ Icc 0 1) →
    mean (fun u ↦ ∏ i ∈ range n, (1 - cut (coin i u) (p i))) = ∏ i ∈ range n, (1 - p i)

/-- The stream itself, with its uniform variables. -/
def single : Base where
  X := Stream
  mean := avg
  coin i u := draw (u i)
  nonneg _ _ := draw_nonneg _
  diff n p q hp hq :=
    (avg_coordinate n (fun s ↦ |cut (draw s) p - cut (draw s) q|)).trans (seed_abs hp hq)
  reject _ _ h := reject_prod _ h

/-- Append an independent stream to a base. -/
def Base.extend (B : Base) : Base where
  X := B.X × Stream
  mean := B.mean.prod avg
  coin i u := B.coin i u.1
  nonneg i _ := B.nonneg i _
  diff n p q hp hq := by
    rw [Mean.prod_eval]
    simp only [avg.const]
    exact B.diff n p q hp hq
  reject n p hp := by
    rw [Mean.prod_eval]
    simp only [avg.const]
    exact B.reject n p hp

end
end TopologyByExample.InjectiveGroup
