/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeBase

/-!
# Local neighbourhoods in the auxiliary space

At each stage we adjoin a sequence of pieces converging to the new point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Escaping

/-- Data introduced at one stage. -/
structure Row where
  /-- The pieces converging to this point. -/
  P : ℕ → Set I
  /-- The closed discrete set. -/
  E : Set I
  /-- The omitted height. -/
  d : Height
  /-- The exceptional sets chosen for a covering request. -/
  S : ℕ → Set I

/-- A basic neighbourhood. -/
def Row.N (r : Row) (a : I) (n : ℕ) : Set I := insert a (⋃ k ≥ n, r.P k)

/-- The largest basic neighbourhood. -/
def Row.D (r : Row) (a : I) := r.N a 0

/-- One generator of the ideal of small sets. -/
def Row.G (r : Row) (a : I) := r.D a ∪ r.E

/-- The neighbourhood basis is decreasing. -/
theorem Row.anti (r : Row) (a : I) : Antitone (r.N a) :=
  fun _ _ h ↦ insert_subset_insert (iUnion₂_mono' fun k hk ↦ ⟨k, h.trans hk, Subset.rfl⟩)

/-- The centre belongs to every basic neighbourhood. -/
theorem Row.mem (r : Row) (a : I) (n : ℕ) : a ∈ r.N a n := mem_insert _ _

/-- Local compatibility of one row with all its predecessors. -/
structure Shape (a : I) (A : Iio a → Row) (r : Row) : Prop where
  /-- The whole generator lies at or below its stage. -/
  below : r.G a ⊆ Iic a
  /-- Each nonempty piece is an earlier basic neighbourhood. -/
  piece : ∀ k, r.P k = ∅ ∨ ∃ (i : Iio a) (n : ℕ), r.P k = (A i).N i n
  /-- Late pieces miss any fixed earlier generator. -/
  late : ∀ i : Iio a, ∃ n, ∀ k ≥ n, Disjoint (r.P k) ((A i).G i)
  /-- The escaping set is made of earlier points. -/
  prior : r.E ⊆ Iio a
  /-- An escaping set meets each earlier compact neighbourhood finitely. -/
  finite : ∀ i : Iio a, (r.E ∩ (A i).D i).Finite
  /-- A nonempty escaping set is attached only at an isolated point. -/
  separate : r.E = ∅ ∨ ∀ k, r.P k = ∅

/-- Every row fits its predecessors. -/
def RegularRows (R : I → Row) : Prop := ∀ a, Shape a (fun i ↦ R i) (R a)

end TopologyByExample.Escaping
