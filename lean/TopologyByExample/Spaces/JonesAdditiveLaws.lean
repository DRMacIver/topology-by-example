/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSkew
public import TopologyByExample.Spaces.JonesAdditiveTangents

/-!
# Equations constraining an additive graph

An increasing analytic change of horizontal coordinate acts on each
vertical by an affine map with slope the horizontal derivative. Its
graph invariance equation, the additive law and prescribed values
are all affine equations in the unknown heights.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff
open JonesGraph

/-- A skew map whose vertical scale is the derivative of its analytic base. -/
structure Motion where
  /-- Increasing base diffeomorphism. -/
  h : AxisMap
  analytic : ContDiff ℝ ω h
  /-- Vertical shift. -/
  b : ℝ → ℝ
  continuous : Continuous b

/-- Plane action of a motion. -/
def Motion.skew (m : Motion) : Skew where
  base := m.h
  over x := ⟨m.h.slope x, m.b x, m.h.positive x⟩
  scale_continuous := m.h.continuous_slope
  bias_continuous := m.continuous

/-- One law in a system of graph constraints. -/
inductive Law
  /-- Additivity. -/
  | add
  /-- Passage through a specified point. -/
  | pin (p : Plane)
  /-- Invariance under a motion. -/
  | move (m : Motion)

noncomputable section

namespace Law

/-- Horizontal equation for a triple of real coordinates. -/
def test (x y z : ℝ) : Law → ℝ
  | add => x + y - z
  | pin p => x - p.1
  | move m => y - m.h x

/-- Linear part in the three heights. -/
def linear (x u v w : ℝ) : Law → ℝ
  | add => u + v - w
  | pin _ => u
  | move m => v - m.h.slope x * u

/-- Right hand side of the height equation. -/
def offset (x : ℝ) : Law → ℝ
  | add => 0
  | pin p => p.2
  | move m => m.b x

/-- Residual for a tuple of heights. -/
def residual (x u v w : ℝ) (l : Law) := l.linear x u v w - l.offset x

theorem residual_shift (l : Law) (x u v w a p q r : ℝ) :
    l.residual x (u + a * p) (v + a * q) (w + a * r) =
      l.residual x u v w + a * l.linear x p q r := by
  cases l <;> simp only [residual, linear] <;> ring

end Law

/-- All height equations over triples satisfying the horizontal equations. -/
def Models (A : Set Law) (f : ℝ → ℝ) : Prop :=
  ∀ l ∈ A, ∀ x y z, l.test x y z = 0 → l.residual x (f x) (f y) (f z) = 0

/-- Existence of at least one global solution. -/
def Solvable (A : Set Law) : Prop := ∃ f, Models A f

namespace Models

variable {A : Set Law} {f : ℝ → ℝ}

theorem additive (h : Models A f) (hl : Law.add ∈ A) (x y : ℝ) :
    f (x + y) = f x + f y := by
  have he := h .add hl x y (x + y) (sub_self _)
  symm
  simpa [Law.residual, Law.linear, Law.offset, sub_eq_zero] using he

theorem pinned (h : Models A f) {p : Plane} (hl : Law.pin p ∈ A) :
    f p.1 = p.2 :=
  sub_eq_zero.mp (h (.pin p) hl p.1 p.1 p.1 (sub_self _))

theorem moved (h : Models A f) {m : Motion} (hl : Law.move m ∈ A) (x : ℝ) :
    f (m.h x) = m.h.slope x * f x + m.b x := by
  have he := h (.move m) hl x (m.h x) x (sub_self _)
  change f (m.h x) - m.h.slope x * f x - m.b x = 0 at he
  rw [add_comm]
  exact sub_eq_iff_eq_add.mp (sub_eq_zero.mp he)

end Models

end

end TopologyByExample.JonesAdditive
