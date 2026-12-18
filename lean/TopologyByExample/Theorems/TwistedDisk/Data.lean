/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FilippovDisk
public import Mathlib.Analysis.Complex.Circle

/-!
# Data for a twisted resolution of the closed disk

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.TwistedDisk

/-- Nonconstant projected paths meeting the interior. -/
abbrev Request := {g : C(unitInterval, ℂ) // ∃ t s, ‖g t‖ < 1 ∧ g t ≠ g s}

/-- Distinct centres with a countable list of tests for each rotation. -/
structure Selection where
  /-- Centre assigned to the path. -/
  p : Request → ℂ
  inj : Function.Injective p
  inside : ∀ i, ‖p i‖ < 1
  hits : ∀ i, p i ∈ range i.val
  /-- Subsets on which to prescribe all limiting directions. -/
  tests : Request → Set (Set ℂ)
  small : ∀ i, (tests i).Countable
  accum : ∀ i, ∀ s ∈ tests i, p i ∈ closure (s \ {p i})
  covers : ∀ s : Set ℂ, IsClosed s → {i | p i ∈ s ∧ s ∉ tests i}.Countable

/-- Ordinary direction, with a dummy value at the centre. -/
def radial (p q : ℂ) : Circle :=
  if h : q ≠ p then FilippovDiskConstructions.unitDir p q h else 1

/-- Rotate the ordinary direction by an angle depending on the radius. -/
def dir (p : ℂ) (u : ℝ → Circle) (q : ℂ) : Circle :=
  u (dist q p) * radial p q

/-- Every direction is approached arbitrarily close to the centre along the set. -/
def Rich (p : ℂ) (u : ℝ → Circle) (s : Set ℂ) : Prop :=
  ∀ a : Circle, ∀ ε : ℝ, 0 < ε →
    ∃ q ∈ s, q ≠ p ∧ dist q p < ε ∧ dist (dir p u q) a < ε

end TopologyByExample.TwistedDisk
