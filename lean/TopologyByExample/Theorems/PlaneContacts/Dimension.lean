/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneContacts.Edge
public import TopologyByExample.Theorems.FixedPointCubical.AvoidResidual
public import TopologyByExample.Theorems.FixedPointSweep.Comparison
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Edge contacts in three dimensions and the cylinder sweep

A small ambient adjustment given by finitely many affine formulas
moves an edge off the exceptional set of a plane. This settles the
last case of the edge positioning lemma and lowers the dimension
bound in the cylinder comparison.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep

/-- Affine germs at all crossings of an edge with a plane in three-space. -/
theorem edge_position_three : EdgePosition 2 :=
  LocalIsolation.DustAvoidance.position fun J ↦ Cubical.avoid_residual J

/-- Edge positioning is available as soon as the base has dimension two. -/
theorem edge_position_of_two {m : ℕ} (hm : 2 ≤ m) : EdgePosition m := by
  rcases hm.eq_or_lt with rfl | h
  · exact edge_position_three
  exact edge_position h

/-- The two grids can be prepared also when the angular cube is a square. -/
theorem Grid.prepare_of_two {m : ℕ} (hm : 2 ≤ m) {𝒢 : Set (Grid m)} (g : 𝒢.Nonempty)
    (r : Grid.Refinable 𝒢) (Q : Grid m) (H : E m ≃ₜ E m)
    (hH : ∃ K : Set (E m), IsCompact K ∧ ∀ x ∉ K, H x = x)
    {O : Set (E m)} (ho : IsOpen O) (hO : ∀ x : V m, ‖x‖ ≤ 1 / 4 → (x, (0 : ℝ)) ∈ O)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ P ∈ 𝒢, ∃ L : E m ≃ₜ E m, (∀ x ∉ O, L x = x) ∧ (∀ y, dist (L y) y < ε) ∧
      P.Prepared Q (H.trans L) :=
  Grid.prepare_of_edges hm (edge_position_of_two hm) g r Q H hH ho hO hε


/-- The cylinder comparison in every ambient dimension at least three. -/
theorem sweep_of_two {m : ℕ} (hm : 2 ≤ m)
    (H : E m ≃ₜ E m) (hH : ∃ C, IsCompact C ∧ ∀ x ∉ C, H x = x)
    (hs : ∀ x ∈ cylinder m, H x ∈ cylinder m → ‖x.1‖ < 1 / 100 ∧ x.2 < 1 / 100 ∧
      ‖(H x).1‖ < 1 / 100 ∧ (H x).2 < 1 / 100)
    {δ : ℝ} (hd : 0 < δ) (hg : ∀ x y : V m, ‖x‖ ≤ 1 → H (x, 0) = (y, 0) → δ < dist x y)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ K L : E m ≃ₜ E m, (∀ x ∉ cylinder m, K x = x) ∧
      (∀ y, dist (L y) y < ε) ∧ (∀ y, 2 ≤ ‖y‖ → L y = y) ∧
      {x ∈ cylinder m | ((K.symm.trans H).trans L) x = x}.Finite ∧
      ∀ x ∈ cylinder m, ((K.symm.trans H).trans L) x = x →
        AffineAt ((K.symm.trans H).trans L) x :=
  sweep_of_edges hm (edge_position_of_two hm) H hH hs hd hg hε

assert_standard_axioms edge_position_three
assert_standard_axioms Grid.prepare_of_two
assert_standard_axioms sweep_of_two

end TopologyByExample.FixedPointIndex.Sweep
