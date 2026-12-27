/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.NearBond
public import TopologyByExample.Theorems.CellLike.SphereCover

/-!
# Paired polyhedral systems

Separate the geometric input to the limit construction from its
existence proof. The open covers pulled back from the same sphere
are coherent with all the full bonding maps.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Poly

/-- The bound on the diameter of a vertex star after one step. -/
def scale (P : Type) [Fintype P] (i : ℕ) : ℝ := min (cut P) ((i : ℝ) + 1)⁻¹

theorem scale_pos (P : Type) [Fintype P] [Nonempty P] (i : ℕ) : 0 < scale P i :=
  lt_min (cut_pos P) (by positivity)

/-- A sequence of polyhedra with full and skeletal bonding maps,
and a persistent obstruction to low-order covers of the full polyhedra. -/
structure Paired (m : ℕ) where
  /-- Vertex orders. -/
  P : ℕ → Type
  [order : ∀ i, PartialOrder (P i)]
  [finite : ∀ i, Fintype (P i)]
  [inhabited : ∀ i, Nonempty (P i)]
  /-- Paired bonding maps. -/
  B : ∀ i, Bond (P (i + 1)) (P i)
  small : ∀ i, (B i).Small (scale (P i) i)
  /-- Coherent maps into a simplex with m+2 vertices. -/
  A : ∀ i, Poly (P i) → Geo (m + 2)
  cont : ∀ i, Continuous (A i)
  comm : ∀ i, A (i + 1) = A i ∘ (B i).a
  noCover : ∀ i (U : Fin (m + 2) → Set (Poly (P i))), (∀ j, IsOpen (U j)) →
    (∀ j, U j ⊆ Sphere.cover (A i) j) → (⋃ j, U j) = Set.univ →
    (∀ x, {j | x ∈ U j}.ncard ≤ m) → False

attribute [instance] Paired.order Paired.finite Paired.inhabited

end TopologyByExample.CellLike
