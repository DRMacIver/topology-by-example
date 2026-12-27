/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Fibrewise coordinates for an increasing sequence of planes

The chart reads a height in the open unit interval. It takes value one
on the part of the vertical line not yet present. The underlying points
are pairs of reals with a topology to be supplied later.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

/-- A point of the surface before choosing the topology. -/
structure Point where
  /-- Horizontal coordinate. -/
  x : ℝ
  /-- Order parameter along a fibre. -/
  y : ℝ

/-- The range of genuine chart heights. -/
abbrev Band := Ioo (0 : ℝ) 1

/-- The common coordinate plane. -/
abbrev Strip := ℝ × Band

/-- Coordinates on an initial part of each vertical line. -/
structure Chart where
  /-- Height, taking the value one outside the chart. -/
  z : Point → ℝ
  pos : ∀ p, 0 < z p
  bound : ∀ p, z p ≤ 1
  mono : ∀ x, Monotone (fun y ↦ z ⟨x, y⟩)
  strict : ∀ x y y', y < y' → z ⟨x, y⟩ < 1 → z ⟨x, y⟩ < z ⟨x, y'⟩
  onto : ∀ x t, t ∈ Band → ∃ y, z ⟨x, y⟩ = t

namespace Chart

variable (f : Chart) {x y y' : ℝ}

/-- The points seen in this chart. -/
def domain := {p | f.z p < 1}

/-- The order parameter of a given height. -/
def atHeight (x : ℝ) (t : Band) := (f.onto x t t.property).choose

/-- The parametrization of the chart. -/
def read (p : Strip) : Point := ⟨p.1, f.atHeight p.1 p.2⟩

theorem atHeight_spec (x : ℝ) (t : Band) : f.z ⟨x, f.atHeight x t⟩ = t :=
  (f.onto x t t.property).choose_spec

theorem height_read (p : Strip) : f.z (f.read p) = p.2 := f.atHeight_spec _ _

theorem mem (p : Strip) : f.read p ∈ f.domain :=
  (f.height_read p).trans_lt p.2.property.2

theorem order (h : f.z ⟨x, y⟩ < f.z ⟨x, y'⟩) : y < y' :=
  lt_of_not_ge fun he ↦ h.not_ge (f.mono x he)

theorem unique (h : f.z ⟨x, y⟩ = f.z ⟨x, y'⟩) (hy : f.z ⟨x, y⟩ < 1) : y = y' := by
  rcases lt_trichotomy y y' with hl | he | hl
  · exact ((f.strict x y y' hl hy).ne h).elim
  · exact he
  exact ((f.strict x y' y hl (h.symm.trans_lt hy)).ne h.symm).elim

theorem read_self (p : Point) (h : p ∈ f.domain) :
    f.read (p.x, ⟨f.z p, f.pos p, h⟩) = p := by
  obtain ⟨x, y⟩ := p
  exact congrArg (Point.mk x) (f.unique (f.atHeight_spec x ⟨_, f.pos _, h⟩)
    (f.mem (x, ⟨_, f.pos _, h⟩)))

theorem range_read : range f.read = f.domain := by
  apply Subset.antisymm
  · rintro _ ⟨p, rfl⟩
    exact f.mem p
  exact fun p hp ↦ ⟨_, f.read_self p hp⟩

theorem lt_at (t : Band) : f.z ⟨x, y⟩ < t ↔ y < f.atHeight x t := by
  rw [← f.atHeight_spec x t]
  refine ⟨fun h ↦ f.order h, fun h ↦ f.strict _ _ _ h ?_⟩
  exact lt_of_le_of_lt (f.mono x h.le) (f.mem (x, t))

theorem at_lt (t : Band) : (t : ℝ) < f.z ⟨x, y⟩ ↔ f.atHeight x t < y := by
  rw [← f.atHeight_spec x t]
  exact ⟨fun h ↦ f.order h, fun h ↦ f.strict _ _ _ h (f.mem (x, t))⟩

end Chart

end TopologyByExample.NormalSurface
