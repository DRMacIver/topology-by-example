/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff

/-!
# Moving a point within an operator neighbourhood

The argument uses only the crossing property of a monotone normality
operator. In the intended application, a contraction moves points by a
countable list of time slices. The points on the path of the base point
are treated separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The point and open set formulation of the monotone normality operator. -/
structure Operator (X : Type*) [TopologicalSpace X] where
  /-- An operator neighbourhood. -/
  act : X → Set X → Set X
  /-- This is open and contains the given point. -/
  tend : ∀ x U, IsOpen U → x ∈ U → IsOpen (act x U) ∧ x ∈ act x U
  /-- Intersecting operator neighbourhoods force one of two cross memberships. -/
  cross : ∀ x U, IsOpen U → x ∈ U → ∀ y V, IsOpen V → y ∈ V →
    (act x U ∩ act y V).Nonempty → x ∈ V ∨ y ∈ U

/-- The move from `e x` to `f x` stays in an operator neighbourhood whose
original open set avoids the base point before and after the move. -/
structure Mark (m : Operator X) (e f : Y → X) (p x : Y) (U : Set X) : Prop where
  /-- The original neighbourhood is open. -/
  isOpen : IsOpen U
  /-- It contains the starting point. -/
  mem : e x ∈ U
  /-- It contains the endpoint. -/
  image_mem : f x ∈ U
  /-- The endpoint is also in the operator neighbourhood. -/
  hit : f x ∈ m.act (e x) U
  /-- The base point starts outside the closure. -/
  avoid : e p ∉ closure U
  /-- The image of the base point also misses the closure. -/
  avoid_image : f p ∉ closure U

/-- Data obtained from a contraction near one point. Only countably many
continuous maps and closed exceptions are needed. -/
structure Motion (m : Operator X) (e : Y → X) (p : Y) where
  /-- The time slices. -/
  map : ℕ → Y → X
  /-- Each time slice is continuous. -/
  continuous : ∀ n, Continuous (map n)
  /-- Closed sets covering the exceptional points. -/
  exception : ℕ → Set Y
  /-- Each exceptional set is closed. -/
  closed : ∀ n, IsClosed (exception n)
  /-- The exceptional sets miss the base point. -/
  outside : ∀ n, p ∉ exception n
  /-- Each other point either lies in an exception or admits a marked move. -/
  move : ∀ x, x ≠ p → (∃ n, x ∈ exception n) ∨
    ∃ n, map n x ≠ e x ∧ ∃ U, Mark m e (map n) p x U

end TopologyByExample.MonotoneContraction
