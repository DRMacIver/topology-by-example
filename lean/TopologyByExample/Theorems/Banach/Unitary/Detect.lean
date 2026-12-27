/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.DirectSum
public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Topology.Algebra.Group.Neighborhood

/-!
# Assembling local tests into one topological group embedding

A family of strongly continuous unitary representations detecting
identity neighborhoods has a faithful and topologically faithful
Hilbert sum. The Hilbert spaces and the index need not be separable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.Oscillation.Strong

universe u v w z

open scoped ENNReal

variable {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Strong convergence in the sum controls the pullback topology of
every component representation. -/
theorem directSum_comap_le {𝕜 : Type v} [NormedField 𝕜] {ι : Type w} {E : ι → Type z}
    [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace 𝕜 (E i)]
    (p : ℝ≥0∞) [Fact (1 ≤ p)] (π : ∀ i, G →* (E i ≃ₗᵢ[𝕜] E i)) (i : ι) :
    comap (directSum p π) (𝓝 1) ≤ comap (π i) (𝓝 1) := by
  have ht : Tendsto (directSum p π ∘ id) (comap (directSum p π) (𝓝 1))
      (𝓝 (directSum p π 1)) := by rw [map_one]; exact tendsto_comap
  have hi := tendsto_component π ht i
  rw [map_one] at hi
  exact hi.le_comap

/-- It suffices to test each neighborhood of the identity separately
by a continuous homomorphism into a unitary group. -/
theorem exists_unitary_of_tests [T0Space G] (h : ∀ V ∈ 𝓝 (1 : G),
    ∃ (E : Type v) (_ : NormedAddCommGroup E) (_ : InnerProductSpace ℂ E)
      (_ : CompleteSpace E) (π : G →* (E ≃ₗᵢ[ℂ] E)), Continuous π ∧ V ∈ comap π (𝓝 1)) :
    ∃ (H : Type (max u v)) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H)
      (_ : CompleteSpace H) (ρ : G →* (H ≃ₗᵢ[ℂ] H)), IsEmbedding ρ := by
  let I := {V : Set G // V ∈ 𝓝 1}
  choose E n e c π hc hv using fun i : I ↦ h i.val i.property
  refine ⟨lp E 2, inferInstance, inferInstance, inferInstance, directSum 2 π,
    IsInducing.isEmbedding (IsTopologicalGroup.isInducing_iff_nhds_one.mpr
      (le_antisymm ?_ ?_))⟩
  · have ht := (continuous_directSum π ENNReal.ofNat_ne_top hc (p := 2)).tendsto 1
    rw [map_one] at ht
    exact ht.le_comap
  intro V hV
  exact directSum_comap_le 2 π (⟨V, hV⟩ : I) (hv ⟨V, hV⟩)

end TopologyByExample.Banach.Oscillation.Strong
