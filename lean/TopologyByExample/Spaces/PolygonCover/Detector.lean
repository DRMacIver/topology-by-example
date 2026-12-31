/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Cup
public import TopologyByExample.Theorems.CommutingPairs.Pairing
public import TopologyByExample.Theorems.CommutingPairs.Trace

/-!
# Detecting the trace in degree two

Evaluate two cocycles on two commuting pairs. The matrix of pairings
is the identity modulo two. For a self-map the analogous matrix has
even trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Criterion

variable {X : Type*} [TopologicalSpace X] [PathConnectedSpace X] {x : X}

/-- The group criterion rules out trace minus one on second homology. -/
theorem rank_trace [FiniteDimensional ℚ (SingularHomology ℚ X 2)]
    (D : Criterion (Loops x)) (rank : Module.finrank ℚ (SingularHomology ℚ X 2) ≤ 2)
    (f : C(X, X)) : Module.finrank ℚ (SingularHomology ℚ X 2) = 2 ∧
      LinearMap.trace ℚ _ (singularHomologyMap ℚ f 2).hom ≠ -1 := by
  obtain ⟨E, hE⟩ := pairings x
  obtain ⟨z, hz⟩ := hE _ _ D.first
  obtain ⟨w, hw⟩ := hE _ _ D.second
  let U (i : Fin 3) := E (cup (D.t 0) (D.t i)) (cup_cocycle D.hs _ _)
  have eval (g : C(X, X)) : ∃ m : Fin 3 → Fin 3 → ℤ,
      (∀ i, U i (singularHomologyMap ℚ g 2 z) = (minor m i 1 : ℚ)) ∧
      (∀ i, U i (singularHomologyMap ℚ g 2 w) = (minor m i 2 : ℚ)) ∧
      (minor m 1 1 : F) + minor m 2 2 = 0 ∧
      (induced x g = MonoidHom.id _ → ∀ i j, (m i j : F) = if i = j then 1 else 0) := by
    obtain ⟨m, e, a, b⟩ := D.evaluation (induced x g)
    exact ⟨m, fun i ↦ (hz g _ _).trans (e i 1), fun i ↦ (hw g _ _).trans (e i 2), a, b⟩
  obtain ⟨m, h₁, h₂, -, h₀⟩ := eval (ContinuousMap.id X)
  rw [singularHomologyMap_id] at h₁ h₂
  obtain ⟨a, b, c, d⟩ := minor_initial m (h₀ (induced_id x))
  obtain ⟨m', k₁, k₂, e, -⟩ := eval f
  exact PolygonCover.rank_trace z w (U 1) (U 2) (singularHomologyMap ℚ f 2).hom rank
    (h₁ 1) (h₂ 1) (h₁ 2) (h₂ 2) (k₁ 1) (k₂ 1) (k₁ 2) (k₂ 2) a b c d e

end TopologyByExample.PolygonCover.Criterion
