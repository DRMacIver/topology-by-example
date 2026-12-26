/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ContinuousMap
public import TopologyByExample.Theorems.Banach.Powers
public import TopologyByExample.Theorems.Banach.Sequence.Separable

/-!
# Sequence and function spaces homeomorphic to the countable power of the line

These equivalences use the norm topology on the Banach spaces and the
product topology on real sequences. They preserve every topological
property of the spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Topology TopologicalSpace
open scoped lp ZeroAtInfty ENNReal

namespace TopologyByExample.Banach

variable {ι : Type*} [Infinite ι] [Countable ι]

/-- All countably infinite sums with finite exponent of nonzero separable
Banach spaces are homeomorphic to the countable product of lines. -/
theorem lp_homeomorph_realPower {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
    [∀ i, NormedSpace ℝ (V i)] [∀ i, Nontrivial (V i)] [∀ i, CompleteSpace (V i)]
    [∀ i, SeparableSpace (V i)] {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞) :
    Nonempty (lp V p ≃ₜ (ℕ → ℝ)) := by
  have := separableSpace_lp (E := V) hp
  exact homeomorph_realPower infiniteDimensional_lp

/-- The classical Hilbert space of square-summable real sequences. -/
theorem l2_homeomorph_realPower : Nonempty (ℓ²(ℕ, ℝ) ≃ₜ (ℕ → ℝ)) :=
  lp_homeomorph_realPower (by norm_num)

/-- The Banach space of null sequences in a nonzero separable Banach space. -/
theorem c0_homeomorph_realPower [TopologicalSpace ι] [DiscreteTopology ι]
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [Nontrivial V]
    [SeparableSpace V] [CompleteSpace V] : Nonempty (C₀(ι, V) ≃ₜ (ℕ → ℝ)) := by
  let e : ℓ¹(ι, V) ≃ₜ C₀(ι, V) := massHomeomorph
  exact ⟨e.symm.trans (lp_homeomorph_realPower (by norm_num)).some⟩

/-- Every infinite-dimensional separable real Banach space is homeomorphic
to the usual separable real Hilbert space. -/
theorem homeomorph_l2 {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace E] [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ E) :
    Nonempty (E ≃ₜ ℓ²(ℕ, ℝ)) :=
  ⟨(homeomorph_realPower hi).some.trans l2_homeomorph_realPower.some.symm⟩

/-- Explicit comparison of the classical continuous-function and sequence spaces. -/
theorem unitInterval_continuousMap_homeomorph_l2 :
    Nonempty (C(unitInterval, ℝ) ≃ₜ ℓ²(ℕ, ℝ)) :=
  ⟨unitInterval_continuousMap_homeomorph_realPower.some.trans l2_homeomorph_realPower.some.symm⟩

/-- Every power of a separable real Banach space is basically homogeneous,
including the case of finite-dimensional factors. -/
theorem basicallyHomogeneous_separable_banach_power (E : Type*) [NormedAddCommGroup E]
    [NormedSpace ℝ E] [SeparableSpace E] [CompleteSpace E] (κ : Type*) :
    BasicallyHomogeneous (κ → E) := by
  cases finite_or_infinite κ with
  | inl h => exact BasicallyHomogeneous.pi fun _ ↦ BasicallyHomogeneous.of_seminormed ℝ E
  | inr h =>
    cases subsingleton_or_nontrivial E with
    | inl hs =>
      exact BasicallyHomogeneous.of_open (isOpen_univ (X := κ → E)) fun x U _ hx ↦
        ⟨Homeomorph.refl _, Set.mem_univ _, fun y _ ↦ Subsingleton.elim x y ▸ hx⟩
    | inr hn =>
      have := separableSpace_lp (E := fun _ : ℕ ↦ ℝ) (p := 2) (by norm_num)
      have hi : ¬ FiniteDimensional ℝ ℓ²(ℕ, ℝ) := infiniteDimensional_lp
      have := l2_homeomorph_realPower.some.symm.injective.nontrivial
      obtain ⟨e⟩ := homeomorph_infinitePowers (E := ℓ²(ℕ, ℝ)) (F := E) κ
      exact (basicallyHomogeneous_power hi κ).of_homeomorph e

end TopologyByExample.Banach
