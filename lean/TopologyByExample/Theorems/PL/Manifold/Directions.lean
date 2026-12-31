/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Local.Link
public import TopologyByExample.Theorems.PL.Realization.Subdivision
public import TopologyByExample.Theorems.PL.Manifold.Sphere
public import TopologyByExample.Theorems.PL.Euler.OrderComplex

/-!
# Spaces of directions in a triangulated topological manifold

A face is a vertex after barycentric subdivision. Its link in the
subdivision is the order complex of the other faces comparable to it.
In dimension `n + 1`, this complex has the homotopy type of the
`n`-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set ContinuousMap

namespace TopologyByExample.PL

open FiniteT0

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V}

/-- The order complex of the strict lower and upper intervals has the
homotopy type of the sphere of directions of the local model. -/
theorem directions_of_manifold {n : ℕ}
    (h : ∀ x : Realization K, LocalModels.At x (Fin n → ℝ)) (p : K.faces)
    [Fintype ↥(Iio p ∪ Ioi p)] :
    Nonempty (McCord.Realization ↥(Iio p ∪ Ioi p) ≃ₕ Metric.sphere (0 : Fin n → ℝ) 1) := by
  let := Fintype.ofFinite K.faces
  let e := subdivisionHomeomorph K
  apply homotopyEquiv_link_of_at
  simpa only [Homeomorph.symm_apply_apply] using
    (h (e (McCord.Realization.vertex p))).map e.symm

/-- The signed count includes the empty chain, so is the negative of
the reduced Euler characteristic of the sphere of directions. -/
theorem chainSum_directions {n : ℕ}
    (h : ∀ x : Realization K, LocalModels.At x (Fin (n + 1) → ℝ)) (p : K.faces)
    [Fintype ↥(Iio p ∪ Ioi p)] :
    chainSum (· ≤ ·) (Finset.univ : Finset ↥(Iio p ∪ Ioi p)) = -((-1 : ℤ) ^ n) := by
  obtain ⟨e⟩ := directions_of_manifold h p
  rw [chainSum_eq_of_hasEuler (hasEuler_of_sphere e)]
  ring

/-- Spaces of directions are simply connected in dimension at least three. -/
theorem simplyConnected_directions {n : ℕ}
    (h : ∀ x : Realization K, LocalModels.At x (Fin (n + 3) → ℝ)) (p : K.faces)
    [Fintype ↥(Iio p ∪ Ioi p)] :
    SimplyConnectedSpace (McCord.Realization ↥(Iio p ∪ Ioi p)) :=
  simplyConnected_of_sphere (directions_of_manifold h p).some

end TopologyByExample.PL
