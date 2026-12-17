/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch9LuzinCompactS
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Theorems.SequentialProduct
public import Mathlib.Analysis.Convex.PathConnected

/-!
# Triangles above Franklin's compactum

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample.FranklinCompact

namespace TopologyByExample.FranklinTriangles

/-- The almost disjoint family. -/
abbrev M := madFamily

/-- The coordinate space. -/
abbrev V := (ℕ ⊕ ↥M) → ℝ

open Classical in
/-- A natural number records all its incident sets. -/
def v (n : ℕ) : V
  | .inl m => if m = n then 1 else 0
  | .inr A => if n ∈ A.val then 1 else 0

open Classical in
/-- A unit vector on the remainder. -/
def d (A : ↥M) : V
  | .inl _ => 0
  | .inr B => if B = A then 1 else 0

/-- Two sorts of radial segments and all incident triangles. -/
def K : Set V := {x | x = 0 ∨
  (∃ (A : ↥M) (b : ℝ), 0 ≤ b ∧ b ≤ 1 ∧ x = b • d A) ∨
  (∃ (n : ℕ) (a : ℝ), 0 ≤ a ∧ a ≤ 1 ∧ x = a • v n) ∨
  ∃ (n : ℕ) (A : ↥M) (a b : ℝ), n ∈ A.val ∧ 0 ≤ a ∧ 0 ≤ b ∧ a + b ≤ 1 ∧
    x = a • v n + b • d A}

end TopologyByExample.FranklinTriangles
