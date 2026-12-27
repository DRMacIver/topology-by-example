/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Scale
public import TopologyByExample.Theorems.Banach.Frechet.Limit

/-!
# Approximation by closed embeddings

This is the part of the shrinking argument that uses completeness.
Starting with maps having small inverse images at one scale, make
successive perturbations with half the remaining error budget. The
limit retains the inverse image bounds at all scales.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.Banach.Shrinking

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y]

/-- In the class `P`, one can make inverse images small at any given
scale while approximating in any neighbourhood of the diagonal. -/
def CanApproximate (P : (X → Y) → Prop) : Prop :=
  ∀ f, P f → ∀ U : Set (Y × Y), IsOpen U → (∀ y, (y, y) ∈ U) →
    ∀ ε > 0, ∃ g, P g ∧ Continuous g ∧ (∀ x, (f x, g x) ∈ U) ∧ AtScale g ε

/-- A continuous approximant and a continuous allowance for later perturbations. -/
structure Stage (P : (X → Y) → Prop) where
  /-- The map at this stage. -/
  f : X → Y
  /-- The class is preserved. -/
  mem : P f
  /-- The map is continuous. -/
  cont : Continuous f
  /-- Allowed error on the target. -/
  r : Y → ℝ
  /-- The allowance varies continuously. -/
  continuous : Continuous r
  /-- The allowance is positive. -/
  pos : ∀ y, 0 < r y

variable {P : (X → Y) → Prop}

namespace Stage

/-- Each step uses at most half the available error and reserves
at most half for all subsequent steps. -/
def Refines (a b : Stage P) (ε : ℝ) : Prop :=
  (∀ x, dist (a.f x) (b.f x) ≤ a.r (a.f x) / 2) ∧
  (∀ x, b.r (b.f x) ≤ a.r (a.f x) / 2) ∧
  ∀ g : X → Y, (∀ x, dist (b.f x) (g x) ≤ b.r (b.f x)) → AtScale g ε

theorem exists_refinement (h : CanApproximate P) (a : Stage P) {ε : ℝ} (hε : 0 < ε) :
    ∃ b : Stage P, a.Refines b ε := by
  let U := {p : Y × Y | dist p.1 p.2 < a.r p.1 / 2 ∧ a.r p.2 < 2 * a.r p.1}
  have ho : IsOpen U :=
    (isOpen_lt (continuous_fst.dist continuous_snd)
      ((a.continuous.comp continuous_fst).div_const _)).inter
    (isOpen_lt (a.continuous.comp continuous_snd)
      (continuous_const.mul (a.continuous.comp continuous_fst)))
  have hd (y) : (y, y) ∈ U := by
    change dist y y < a.r y / 2 ∧ a.r y < 2 * a.r y
    rw [dist_self]
    constructor <;> linarith [a.pos y]
  obtain ⟨g, hg, hc, hu, he⟩ := h a.f a.mem _ ho hd ε hε
  obtain ⟨r, hr, hp, hm⟩ := he.stable
  refine ⟨⟨g, hg, hc, fun y ↦ min (a.r y / 4) (r y), (a.continuous.div_const _).min hr,
    fun y ↦ lt_min (div_pos (a.pos y) (by norm_num)) (hp y)⟩,
    fun x ↦ (hu x).1.le, fun x ↦ ?_, fun f hf ↦ hm f fun x ↦ (hf x).trans (min_le_right _ _)⟩
  have hx : a.r (g x) < 2 * a.r (a.f x) := (hu x).2
  exact (min_le_left _ _).trans (show a.r (g x) / 4 ≤ a.r (a.f x) / 2 from by linarith)

variable {a : ℕ → Stage P}

theorem allowance (hs : ∀ n, (a n).Refines (a (n + 1)) (1 / ((n : ℝ) + 1)))
    (hb : ∀ y, (a 0).r y ≤ 1) (x : X) (n : ℕ) :
    (a n).r ((a n).f x) ≤ 1 / (2 : ℝ) ^ n := by
  induction n with
  | zero => simpa using hb ((a 0).f x)
  | succ n ih =>
    rw [pow_succ, ← div_div]
    exact ((hs n).2.1 x).trans (div_le_div_of_nonneg_right ih (by norm_num))

theorem dist_add_allowance (hs : ∀ n, (a n).Refines (a (n + 1)) (1 / ((n : ℝ) + 1)))
    (x : X) {n m : ℕ} (hm : n ≤ m) :
    dist ((a n).f x) ((a m).f x) + (a m).r ((a m).f x) ≤ (a n).r ((a n).f x) := by
  induction m, hm using Nat.le_induction with
  | base => simp
  | succ m _ ih =>
    linarith [(hs m).1 x, (hs m).2.1 x, dist_triangle ((a n).f x) ((a m).f x) ((a (m + 1)).f x)]

end Stage

end TopologyByExample.Banach.Shrinking
