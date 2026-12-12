/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Columns

/-!
# Local chain identities for a labelled approximation

We work on simplices contained in small balls. When the dimension
increases by one, the approximate boundary is supported close enough
to the chosen centre to be filled in the next ball. Above the dimension
bound on the cover, repeated labels make the approximate boundary zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

open Metric

variable {X : Type*} [MetricSpace X] {m D : ℕ}

/-- Metric control on the centres, labels and fillings in a scheme. -/
structure Control (P : Scheme X m) (f : C(X, X)) (D : ℕ) (r : ℕ → ℝ) (δ : ℝ) : Prop where
  /-- The radii are positive. -/
  pos : ∀ n, 0 < r n
  /-- More room is allowed in higher degrees. -/
  mono : Monotone r
  /-- A ball of radius δ has at most D + 1 labels. -/
  order : ∀ x, (P.label '' ball x δ).ncard ≤ D + 1
  /-- Any nonempty subset of the nearby labels gives a centre close to the image of x. -/
  close : ∀ x (A : Finset (Fin m)), A.Nonempty → ↑A ⊆ P.label '' ball x δ →
    dist (P.center A) (f x) < r 0 / 2
  /-- The chosen linear operators fill sufficiently small cycles. -/
  fills : ∀ n < D, ∀ A c, Supported (ball (P.center A) (2 * r n)) c → Cycle c →
    bd X n (P.fill n A c) = c ∧ Supported (ball (P.center A) (r (n + 1) / 2)) (P.fill n A c)

namespace Control

variable {P : Scheme X m} {f : C(X, X)} {r : ℕ → ℝ} {δ : ℝ} (h : Control P f D r δ)

theorem nearby {n : ℕ} {s : Simplex X n} {x : X} (hs : range s ⊆ ball x δ) :
    ↑(labels P.label s) ⊆ P.label '' ball x δ := by
  intro i hi
  obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
  exact ⟨s (.single j), hs ⟨_, rfl⟩, rfl⟩

private theorem face_nearby {n : ℕ} {s : Simplex X (n + 1)} {t : Simplex X n} {x : X}
    (hs : range s ⊆ ball x δ) (ht : t ∈ (bd X n (vec s)).support) :
    range t ⊆ ball x δ := by
  obtain ⟨i, rfl⟩ := face_support ht
  exact fun _ ⟨u, hu⟩ ↦ hs ⟨stdFaceMap i u, hu⟩

private def Respects (P : Scheme X m) : ∀ n, Simplex X n → Prop
  | 0, _ => True
  | n + 1, s => bd X n (P.approx (n + 1) (vec s)) = P.approx n (bd X n (vec s))

private theorem cycle_of_faces {n : ℕ} (s : Simplex X (n + 1))
    (he : ∀ t ∈ (bd X n (vec s)).support, Respects P n t) :
    Cycle (P.approx n (bd X n (vec s))) := by
  cases n with
  | zero => rw [Cycle, P.approx_aug, aug_bd]
  | succ n =>
    have heq := eq_on_support ((bd X n).comp (P.approx (n + 1)))
      ((P.approx n).comp (bd X n)) (c := bd X (n + 1) (vec s)) he
    rw [Cycle]
    simpa only [LinearMap.comp_apply, bd_bd, map_zero] using heq

include h

private theorem control (n : ℕ) (hn : n ≤ D) (s : Simplex X n) (x : X)
    (hs : range s ⊆ ball x δ) :
    Supported (ball (f x) (r n)) (P.approx n (vec s)) ∧ Respects P n s := by
  induction n with
  | zero =>
    refine ⟨?_, trivial⟩
    rw [P.approx_zero]
    intro t ht z hz
    have ht' : t = constSimplex 0 (P.center (labels P.label s)) := by
      simpa [vec] using ht
    subst t
    obtain ⟨u, rfl⟩ := hz
    change dist (P.center (labels P.label s)) (f x) < r 0
    exact (h.close x _ (labels_nonempty _ _) (nearby hs)).trans (half_lt_self (h.pos 0))
  | succ n ih =>
    let A := labels P.label s
    have hnear := h.close x A (labels_nonempty _ _) (nearby hs)
    have hr := h.mono (Nat.zero_le n)
    have hr' := h.mono (Nat.zero_le (n + 1))
    have hi := fun t ht ↦ ih (Nat.le_of_succ_le hn) t (face_nearby hs ht)
    have hc := cycle_of_faces s (fun t ht ↦ (hi t ht).2)
    have hsupp : Supported (ball (P.center A) (2 * r n)) (P.approx n (bd X n (vec s))) := by
      intro u hu z hz
      obtain ⟨t, ht, htu⟩ := mem_image_support (P.approx n) hu
      have hz' := mem_ball.mp ((hi t ht).1 u htu hz)
      rw [mem_ball]
      linarith [dist_triangle_right z (P.center A) (f x), h.pos 0]
    obtain ⟨hb, hf⟩ := h.fills n hn A _ hsupp hc
    rw [Respects, P.approx_succ]
    refine ⟨hf.mono ?_, hb⟩
    intro z hz
    rw [mem_ball] at hz ⊢
    linarith [dist_triangle z (P.center A) (f x)]

/-- The approximation stays in a prescribed ball around the image. -/
theorem supported (n : ℕ) (hn : n ≤ D) (s : Simplex X n) (x : X)
    (hs : range s ⊆ ball x δ) :
    Supported (ball (f x) (r n)) (P.approx n (vec s)) :=
  (h.control n hn s x hs).1

/-- Keep only the first D + 1 degrees of the approximation. -/
def truncate (P : Scheme X m) (D n : ℕ) : Ch X n →ₗ[ℚ] Ch X n :=
  if n ≤ D then P.approx n else 0

theorem chain (n : ℕ) (s : Simplex X (n + 1)) (hs : ∃ x, range s ⊆ ball x δ) :
    bd X n (truncate P D (n + 1) (vec s)) = truncate P D n (bd X n (vec s)) := by
  obtain ⟨x, hx⟩ := hs
  by_cases hl : n + 1 ≤ D
  · rw [truncate, ite_eq_left hl, truncate, ite_eq_left (Nat.le_of_succ_le hl)]
    exact (h.control _ hl s x hx).2
  rw [truncate, ite_eq_right hl, LinearMap.zero_apply, map_zero, truncate]
  split
  · symm
    apply P.boundary_zero
    rw [← ncard_coe_finset]
    exact (ncard_le_ncard (nearby hx)).trans ((h.order x).trans (by omega))
  · rfl

/-- If the displacement is at least the two error bounds then every simplex
in the approximation is disjoint from its input simplex. -/
theorem separate (hm : ∀ x, r D + δ ≤ dist (f x) x) (n : ℕ) (s : Simplex X n)
    (hs : ∃ x, range s ⊆ ball x δ) :
    ∀ t ∈ (truncate P D n (vec s)).support, Disjoint (range s) (range t) := by
  obtain ⟨x, hx⟩ := hs
  rw [truncate]
  split
  · rename_i hn
    intro t ht
    apply disjoint_left.mpr
    intro z hz hzt
    have h₁ := mem_ball.mp (hx hz)
    have h₂ := mem_ball.mp ((h.control n hn s x hx).1 t ht hzt)
    linarith [dist_triangle_left (f x) x z, h.mono hn, hm x]
  · simp

end Control

end TopologyByExample.Lefschetz
