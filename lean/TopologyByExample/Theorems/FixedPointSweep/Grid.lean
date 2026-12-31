/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointOnFlats
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Analysis.Convex.Segment

/-!
# Finite angular grids and separated contacts

The patches in a grid are compact subsets of the angular space. The
boundary of a patch can have a finer subdivision than its interior.
Refining the k-skeleton therefore leaves all higher patches unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

/-- The angular coordinates in a cylinder. -/
abbrev V (m : ℕ) := Fin m → ℝ

/-- Coordinates including the height. -/
abbrev E (m : ℕ) := V m × ℝ

variable {m : ℕ}

/-- A family of patches indexed by their dimensions. -/
structure Grid (m : ℕ) where
  /-- Closed patches in each dimension. -/
  cell : ℕ → Set (Set (V m))
  /-- Finitely many patches per dimension. -/
  finite : ∀ k, (cell k).Finite
  /-- There is no dimension above the ambient dimension. -/
  dim : ∀ {k A}, A ∈ cell k → k ≤ m
  /-- Compactness of a closed patch. -/
  compact : ∀ {k A}, A ∈ cell k → IsCompact A
  /-- The patches fit inside the working cube. -/
  bound : ∀ {k A}, A ∈ cell k → ∀ x ∈ A, ‖x‖ ≤ 1 / 4
  /-- Each patch lies in finitely many flats of its dimension. -/
  flats : ∀ {k A}, A ∈ cell k → OnFlats k A
  /-- Each edge is a segment joining distinct vertices. -/
  edge : ∀ {A}, A ∈ cell 1 → ∃ a b, a ≠ b ∧ A = segment ℝ a b ∧ {a} ∈ cell 0 ∧ {b} ∈ cell 0
  /-- Intersections of different patches of one dimension belong to lower dimensions. -/
  lower : ∀ {k A B}, A ∈ cell k → B ∈ cell k → A ≠ B →
    ∀ x ∈ A, x ∈ B → ∃ j < k, ∃ C ∈ cell j, x ∈ C

/-- A local affine formula, with no condition on its linear part. -/
def AffineAt (H : E m → E m) (x : E m) : Prop :=
  ∃ (A : E m →ₗ[ℝ] E m) (b : E m), ∀ᶠ z in 𝓝 x, H z = A z + b

namespace Grid

/-- Refining a lower skeleton leaves larger cells intact. -/
def Refines (Q P : Grid m) (k : ℕ) (ε : ℝ) : Prop :=
  (∀ j, k < j → Q.cell j = P.cell j) ∧
  (∀ A ∈ Q.cell k, ∃ B ∈ P.cell k, A ⊆ B) ∧
  (∀ A ∈ Q.cell k, ∀ x ∈ A, ∀ y ∈ A, dist x y < ε)

/-- Source grids in this collection permit arbitrarily fine subdivisions
of one skeleton at a time. -/
def Refinable (𝒢 : Set (Grid m)) : Prop :=
  ∀ P ∈ 𝒢, ∀ k, 2 ≤ k → k < m → ∀ ε : ℝ, 0 < ε → ∃ Q ∈ 𝒢, Q.Refines P k ε

/-- A contact on the base of the cylinder. -/
def Contact (H : E m → E m) (A B : Set (V m)) : Prop :=
  ∃ x ∈ A, ∃ y ∈ B, H (x, 0) = (y, 0)

/-- Conditions on the two grids before the angular sweep. -/
structure Prepared (P Q : Grid m) (H : E m → E m) : Prop where
  /-- Dimension bound at every contact. -/
  dim : ∀ {p q A B}, A ∈ P.cell p → B ∈ Q.cell q → Contact H A B → m + 1 ≤ p + q
  /-- At the middle dimensions each source patch has at most one forbidden partner. -/
  unique : ∀ {p q A B C}, A ∈ P.cell p → B ∈ Q.cell q → C ∈ Q.cell q →
    p + q = m + 1 → 2 ≤ p → p < m → Contact H A B → Contact H A C → B = C
  /-- The two extreme types of equality contact have affine neighbourhoods. -/
  affine : ∀ {p q A B}, A ∈ P.cell p → B ∈ Q.cell q → p + q = m + 1 →
    (p = 1 ∨ q = 1) → ∀ x ∈ A, ∀ y ∈ B, H (x, 0) = (y, 0) → AffineAt H (x, 0)

end Grid

end TopologyByExample.FixedPointIndex.Sweep
