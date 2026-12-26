/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.Character
public import TopologyByExample.Theorems.Banach.Rosenthal.ProperAction
public import TopologyByExample.Theorems.Banach.Rosenthal.CubeRosenthal

/-!
# A Rosenthal-trivial Polish group with a nontrivial abstract plane action

Take the semidirect product of the homeomorphism group of the Hilbert cube
with a separable Banach space on which its difference span is dense and
proper. Continuous Rosenthal representations kill the homeomorphism group,
hence the full semidirect product by density. The properness of the span
nevertheless gives a nontrivial action of the discrete group by plane rotations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.Banach

open HomeomorphismGroup
open scoped Semidirect

attribute [local instance] homeomorphTopology

universe u

/-- A Polish group with only trivial strongly continuous isometric
representations on Rosenthal spaces and a nontrivial abstract representation
by rotations of the real plane. -/
theorem exists_rosenthal_trivial_discrete_rotation :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ PolishSpace G ∧
      (∀ (V : Type u) [NormedAddCommGroup V] [NormedSpace ℝ V],
        IsRosenthal V → ∀ ρ : StrongLinearAction G V, ∀ g v, ρ.act g v = v) ∧
      ∃ ρ : G → ℂ ≃ₗᵢ[ℝ] ℂ, (∀ z, ρ 1 z = z) ∧
        (∀ a b z, ρ (a * b) z = ρ a (ρ b z)) ∧ ∃ a z, ρ a z ≠ z := by
  have := isTopologicalGroup_homeomorph Cube
  have := polishSpace_homeomorph_hilbertCube
  obtain ⟨e, he⟩ := exists_isEmbedding_homeomorph_hilbertCube (Multiplicative ℤ)
  obtain ⟨E, _, _, π, hE, _, hd, hp⟩ := exists_action_of_discrete_subgroup e he
  have : PolishSpace (Multiplicative E) := hE
  refine ⟨π.AffineGroup, inferInstance, inferInstance, π.isTopologicalGroup_affineGroup,
    inferInstance, ?_, π.exists_rotation_of_ne_top hp⟩
  intro V _ _ hV ρ
  refine π.trivial_of_dense_differenceSpan hd ρ ?_
  exact trivial_of_rosenthal (ρ.comp SemidirectProduct.inr Semidirect.continuous_inr) hV

end TopologyByExample.Banach
