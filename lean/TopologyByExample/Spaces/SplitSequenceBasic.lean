/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceDirection
public import Mathlib.Topology.Clopen

/-!
# Split sequence fans

For each tip and level take a copy of a common fibre. A direction
visits at most one such cell in each row and attaches a limit to
clopen patches in its cells.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences

open Set

/-- Clopen patches for the directions in a split sequence fan. -/
structure Data (X F : Type) [TopologicalSpace F] where
  /-- The patch used by a direction at a particular level. -/
  patch : Direction X → ℕ → Set F
  /-- Every patch is clopen. -/
  clopen : ∀ d n, IsClopen (patch d n)
  /-- Each patch contains a point. -/
  inhabited : ∀ d n, (patch d n).Nonempty
  /-- Distinct directions use disjoint patches at sufficiently high levels. -/
  apart : ∀ d e, d ≠ e → ∃ k, ∀ n ≥ k, Disjoint (patch d n) (patch e n)

namespace Data

variable {X F : Type} [TopologicalSpace F]

/-- The tips, limits and points inside cells. -/
inductive Space (M : Data X F)
  | tip : X → Space M
  | limit : Direction X → Space M
  | site : (X × ℕ) → F → Space M

open Space

variable (M : Data X F)

/-- A tail of full cells at a tip. -/
def row (x : X) (k : ℕ) : Set M.Space :=
  {p | match p with
    | tip y => y = x
    | limit _ => False
    | site u _ => u.1 = x ∧ k ≤ u.2}

/-- A tail of patches at a limit. -/
def ray (d : Direction X) (k : ℕ) : Set M.Space :=
  {p | match p with
    | tip _ => False
    | limit e => e = d
    | site u y => u ∈ d.cells ∧ k ≤ u.2 ∧ y ∈ M.patch d u.2}

end Data

end TopologyByExample.SplitSequences
