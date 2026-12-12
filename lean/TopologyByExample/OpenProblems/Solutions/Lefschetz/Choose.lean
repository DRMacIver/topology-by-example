/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Control
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.LocalScale
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.LocalLabels
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Fill

/-!
# A controlled scheme from a dimension bound

Choose successively smaller radii for local contractions, then choose
a finite labelling so that nearby points have close images. For each
set of labels, one of its centres determines a local filling operator.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

open Metric

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Choose a controlled approximation through degree D with at most q + 1
labels near each point. The two bounds are kept separate for use in higher degrees. -/
theorem choose_scheme [Nonempty X] (lc : LocallyContractibleSpace X)
    (f : C(X, X)) {q D : ℕ} (hD : CoveringDimLe X q) (hle : q ≤ D)
    {ε : ℝ} (he : 0 < ε) :
    ∃ (m : ℕ) (P : Scheme X m) (r : ℕ → ℝ) (δ : ℝ),
      0 < δ ∧ r D + δ ≤ ε ∧ Control P f D r δ ∧
        (∀ x, (P.label '' ball x δ).ncard ≤ q + 1) ∧
        (∀ x z, z ∈ ball x δ → dist (f z) (f x) < r 0) := by
  classical
  obtain ⟨r, hr, hm, htop, hb⟩ := scales lc D (half_pos he)
  obtain ⟨m, c, a, d, hd, ha⟩ := label_cover f hD (half_pos (hr 0))
  let δ := min d (ε / 2)
  have hδ (x : X) : ball x δ ⊆ ball x d := ball_subset_ball (min_le_left _ _)
  let u (A : Finset (Fin m)) := if h : A.Nonempty then c h.choose else Classical.arbitrary X
  have hex (n : ℕ) (A : Finset (Fin m)) :
      ∃ L : Ch X n →ₗ[ℚ] Ch X (n + 1), n < D → ∀ z,
        Supported (ball (u A) (2 * r n)) z → Cycle z →
          bd X n (L z) = z ∧ Supported (ball (u A) (r (n + 1) / 2)) (L z) := by
    by_cases hn : n < D
    · obtain ⟨h, hh⟩ := hb n hn (u A)
      obtain ⟨L, hL⟩ := local_fill h hh n
      exact ⟨L, fun _ ↦ hL⟩
    · exact ⟨0, fun h ↦ (hn h).elim⟩
  choose L hL using hex
  have ho (x : X) : (a '' ball x δ).ncard ≤ q + 1 :=
    (ncard_le_ncard (image_mono (hδ x))).trans (ha x).1
  refine ⟨m, ⟨a, u, L⟩, r, δ, lt_min hd (half_pos he),
    by linarith [show δ ≤ ε / 2 from min_le_right _ _],
    ⟨hr, hm, fun x ↦ (ho x).trans (Nat.add_le_add_right hle 1), ?_,
      fun n hn A ↦ hL n A hn⟩, ho, ?_⟩
  · intro x A hA hs
    change dist (u A) (f x) < r 0 / 2
    dsimp only [u]
    rw [dite_eq_left hA]
    obtain ⟨z, hz, heq⟩ := hs hA.choose_spec
    rw [← heq]
    exact (ha x).2 z (hδ x hz)
  · intro x z hz
    have h₁ := (ha x).2 z (hδ x hz)
    have h₂ := (ha z).2 z (mem_ball_self hd)
    linarith [dist_triangle_left (f z) (f x) (c (a z))]

end TopologyByExample.Lefschetz
