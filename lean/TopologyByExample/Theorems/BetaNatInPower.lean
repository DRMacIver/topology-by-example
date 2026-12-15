/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# `βℕ` embeds in powers of Hausdorff spaces

Let `Y` be a strongly connected Urysohn space with two distinct points `a` and `c` (the corkscrew
dispersion tree). Products of strongly connected spaces are strongly connected and products of
Urysohn spaces are Urysohn, so `Y ^ 𝒫(ℕ)` is both. The two-point subspace `{a, c}` is discrete,
so `Y ^ 𝒫(ℕ)` contains the Cantor cube `2 ^ 𝒫(ℕ)`, and `βℕ` embeds in that cube by sending an
ultrafilter to its indicator function on `𝒫(ℕ)`: this map is continuous and injective from a
compact space to a Hausdorff space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample

open Classical in
/-- The Stone–Čech compactification of `ℕ` embeds in the Cantor cube `2 ^ 𝒫(ℕ)`. -/
theorem isClosedEmbedding_ultrafilter_indicator :
    IsClosedEmbedding (fun (u : Ultrafilter ℕ) (A : Set ℕ) ↦ decide (A ∈ u)) := by
  refine Continuous.isClosedEmbedding (continuous_pi fun A ↦ ?_) fun u v h ↦ ?_
  · refine continuous_discrete_rng.2 fun b ↦ ?_
    cases b
    · have : (fun u : Ultrafilter ℕ ↦ decide (A ∈ u)) ⁻¹' {false} = {u | Aᶜ ∈ u} := by
        ext u
        simp [Ultrafilter.compl_mem_iff_notMem]
      rw [this]
      exact ultrafilter_isOpen_basic _
    · have : (fun u : Ultrafilter ℕ ↦ decide (A ∈ u)) ⁻¹' {true} = {u | A ∈ u} := by
        ext u
        simp
      rw [this]
      exact ultrafilter_isOpen_basic _
  · refine Ultrafilter.ext fun A ↦ ?_
    simpa using congrFun h A

/-- If a Hausdorff space `Y` has two distinct points, then `βℕ` embeds in `Y ^ 𝒫(ℕ)`. -/
theorem containsBetaNat_pi {Y : Type*} [TopologicalSpace Y] [T2Space Y] {a c : Y} (hac : a ≠ c) :
    ContainsBetaNat (Set ℕ → Y) := by
  let φ : Bool → Y := fun b ↦ if b then a else c
  have hφ : IsEmbedding φ := by
    refine (Continuous.isClosedEmbedding continuous_of_discreteTopology ?_).isEmbedding
    intro b d h
    cases b <;> cases d <;> simp_all [φ, eq_comm]
  exact ⟨_, (IsEmbedding.piMap fun _ ↦ hφ).comp
    isClosedEmbedding_ultrafilter_indicator.isEmbedding⟩

end TopologyByExample
