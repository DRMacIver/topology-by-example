/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Projection
public import Mathlib.Topology.MetricSpace.Lipschitz

/-!
# Approximate identifications in a tower of metric spaces

Each choice of homeomorphism controls both the one-step error in the
current space and the error after transport to the initial space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.Frechet

variable {Y : ℕ → Type*} [∀ n, MetricSpace (Y n)] (T : ∀ n, Y (n + 1) → Y n)

/-- Return m steps back down the tower to level k. -/
def back (k : ℕ) : (m : ℕ) → Y (k + m) → Y k
  | 0 => id
  | m + 1 => back k m ∘ T (k + m)

theorem back_lipschitz (hl : ∀ n, LipschitzWith 1 (T n)) (k m : ℕ) :
    LipschitzWith 1 (back T k m) := by
  induction m with
  | zero => exact LipschitzWith.id
  | succ m ih => simpa only [one_mul] using! ih.comp (hl (k + m))

omit [∀ n, MetricSpace (Y n)] in
theorem back_apply {X : Type*} {p : ∀ n, X → Y n} (hp : ∀ n x, T n (p (n + 1) x) = p n x)
    (k m : ℕ) (x : X) : back T k m (p (k + m) x) = p k x := by
  induction m with
  | zero => rfl
  | succ m ih => exact (congrArg (back T k m) (hp (k + m) x)).trans ih

/-- Coordinate identifications controlling the forward and backward errors. -/
theorem exists_identifications (hn : ∀ n, IsNearHomeomorphism (T n)) :
    ∃ e : ∀ n, Y n ≃ₜ Y 0, ∀ n,
      (∀ u, dist (e n (T n u)) (e (n + 1) u) ≤ 1 / (2 : ℝ) ^ n) ∧
      (∀ y, dist ((e n).symm y) (T n ((e (n + 1)).symm y)) ≤ 1 / (2 : ℝ) ^ n) := by
  have step (n : ℕ) (a : Y n ≃ₜ Y 0) : ∃ b : Y (n + 1) ≃ₜ Y 0,
      (∀ u, dist (a (T n u)) (b u) ≤ 1 / (2 : ℝ) ^ n) ∧
      (∀ y, dist (a.symm y) (T n (b.symm y)) ≤ 1 / (2 : ℝ) ^ n) := by
    let r := 1 / (2 : ℝ) ^ n
    let U : Set (Y n × Y n) := {p | dist (a p.1) (a p.2) < r} ∩ {p | dist p.1 p.2 < r}
    have ho : IsOpen U := (isOpen_lt
      ((a.continuous.comp continuous_fst).dist (a.continuous.comp continuous_snd))
      continuous_const).inter (isOpen_lt (continuous_fst.dist continuous_snd) continuous_const)
    have hr : 0 < r := by unfold r; positivity
    obtain ⟨h, hh⟩ := hn n U ho (fun y ↦ by simp [U, hr])
    refine ⟨h.trans a, fun u ↦ le_of_lt (hh u).1, fun y ↦ ?_⟩
    have hy : dist (T n (h.symm (a.symm y))) (h (h.symm (a.symm y))) < r :=
      (hh (h.symm (a.symm y))).2
    rw [h.apply_symm_apply, dist_comm] at hy
    exact hy.le
  choose advanceMap hadvanceMap using step
  let e : ∀ n, Y n ≃ₜ Y 0 := Nat.rec (motive := fun n ↦ Y n ≃ₜ Y 0)
    (Homeomorph.refl (Y 0)) advanceMap
  exact ⟨e, fun n ↦ hadvanceMap n (e n)⟩

end TopologyByExample.Banach.Frechet
