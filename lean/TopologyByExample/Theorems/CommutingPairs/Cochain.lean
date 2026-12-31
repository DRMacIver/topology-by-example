/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CommutingPairs.Sides

/-!
# Pairing group cocycles with singular chains

A group two-cocycle can be evaluated on successive edges of a
triangle. The tetrahedron identity says precisely that this kills
boundaries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- The cocycle equation with trivial action on the rationals. -/
def Cocycle {H : Type*} [Group H] (C : H → H → ℚ) : Prop :=
  ∀ g h k, C g h + C (g * h) k = C g (h * k) + C h k

variable {X : Type*} [TopologicalSpace X] [PathConnectedSpace X] {x : X}

/-- Pair a group cochain with a rational singular two-chain. -/
def onChains (C : Loops x → Loops x → ℚ) : ConcreteChain ℚ X 2 →ₗ[ℚ] ℚ :=
  Finsupp.lsum ℚ fun s ↦ LinearMap.smulRight LinearMap.id
    (C (side x s 0 1) (side x s 1 2))

theorem onChains_single (C : Loops x → Loops x → ℚ) (s : Sim X 2) (r : ℚ) :
    onChains C (Finsupp.single s r) = r * C (side x s 0 1) (side x s 1 2) := by
  simp only [onChains, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
    smul_eq_mul]

theorem onChains_boundary {C : Loops x → Loops x → ℚ} (h : Cocycle C)
    (z : ConcreteChain ℚ X 3) : onChains C (concreteBoundary ℚ X 2 z) = 0 := by
  refine Finsupp.induction_linear z (by simp) (fun a b ha hb ↦ by simp [ha, hb]) fun s r ↦ ?_
  have e := h (side x s 0 1) (side x s 1 2) (side x s 2 3)
  rw [side_trans, side_trans] at e
  rw [concreteBoundary_single, map_sum, Fin.sum_univ_four]
  simp only [map_smul, onChains_single, side_face, smul_eq_mul]
  change (-1 : ℚ)^0 * (r * C (side x s 1 2) (side x s 2 3)) +
    (-1 : ℚ)^1 * (r * C (side x s 0 2) (side x s 2 3)) +
    (-1 : ℚ)^2 * (r * C (side x s 0 1) (side x s 1 3)) +
    (-1 : ℚ)^3 * (r * C (side x s 0 1) (side x s 1 2)) = 0
  linear_combination -r * e

end TopologyByExample.PolygonCover
