/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Power.Absorption
public import TopologyByExample.Theorems.Banach.Power.Classification

/-!
# Retracts of Cartesian powers

For targets of infinite dimension, the existence of a retraction onto
a product of Banach spaces forces the exact cardinal inequalities for
absorption. In finite dimension one can realize every smaller dimension
as a linear factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals

universe u v w z

open Module

/-- Existence of a copy of one space in another admitting a continuous
retraction. -/
def RetractsFrom (X : Type*) (Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∃ (i : X → Y) (r : Y → X), IsEmbedding i ∧ Continuous r ∧ LeftInverse r i

theorem retractsFrom_factor {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [Nonempty Z] (e : (Z × X) ≃ₜ Y) : RetractsFrom X Y := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  exact ⟨fun x ↦ e (z, x), Prod.snd ∘ e.symm, e.isEmbedding.comp (isEmbedding_prodMkRight z),
    continuous_snd.comp e.symm.continuous, fun x ↦ by simp⟩

theorem RetractsFrom.continuous_injection {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (h : RetractsFrom X Y) :
    ∃ i : X → Y, Continuous i ∧ Injective i := by
  obtain ⟨i, _, hi, _⟩ := h
  exact ⟨i, hi.continuous, hi.injective⟩

theorem retractsFrom_finiteDimensional_iff {E F : Type*} [TopologicalSpace E]
    [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]
    [TopologicalSpace F] [AddCommGroup F] [Module ℝ F] [IsTopologicalAddGroup F]
    [ContinuousSMul ℝ F] [T2Space E] [T2Space F] [FiniteDimensional ℝ F] :
    RetractsFrom E F ↔ FiniteDimensional ℝ E ∧ finrank ℝ E ≤ finrank ℝ F := by
  constructor
  · intro h
    obtain ⟨i, hi, hj⟩ := h.continuous_injection
    exact finiteDimensional_of_continuous_injective hi hj
  rintro ⟨he, h⟩
  have hd : finrank ℝ ((Fin (finrank ℝ F - finrank ℝ E) → ℝ) × E) = finrank ℝ F := by
    simp [finrank_prod, Nat.sub_add_cancel h]
  exact retractsFrom_factor
    (nonempty_homeomorph_iff_of_finiteDimensional.mpr ⟨inferInstance, hd⟩).some

variable {I : Type u} {J : Type v} {X : I → Type w} {F : Type z}
  [∀ i, NormedAddCommGroup (X i)] [∀ i, NormedSpace ℝ (X i)] [∀ i, CompleteSpace (X i)]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

omit [∀ i, CompleteSpace (X i)] [∀ i, NormedSpace ℝ (X i)]
  [NormedSpace ℝ F] [CompleteSpace F] in
/-- Index and density obstructions only use the embedding and the
retraction separately. -/
theorem RetractsFrom.bounds [∀ i, Nontrivial (X i)]
    (h : RetractsFrom (∀ i, X i) (J → F)) :
    lift.{v} (card I) ≤ lift.{u} (card J) ∧
    ∀ i, lift.{z} (density (X i)) ≤ lift.{w} (density F) := by
  obtain ⟨s, r, hs, hr, he⟩ := h
  refine ⟨lift_card_le_of_injective_pi (x := 0) hs.continuous.continuousAt hs.injective,
    fun i ↦ lift_density_le_of_power ((continuous_apply i).comp hr) ?_⟩
  classical
  refine Surjective.denseRange fun x ↦ ⟨s (Pi.single i x), ?_⟩
  simp [he _]

/-- Exact criterion for a product of nonzero Banach spaces to be a
retract of an infinite-dimensional power. -/
theorem retractsFrom_power_iff [∀ i, Nontrivial (X i)] (hj : ¬ FiniteDimensional ℝ (J → F)) :
    RetractsFrom (∀ i, X i) (J → F) ↔
      lift.{v} (card I) ≤ lift.{u} (card J) ∧
      ∀ i, lift.{z} (density (X i)) ≤ lift.{w} (density F) :=
  ⟨RetractsFrom.bounds, fun ⟨hc, hd⟩ ↦ retractsFrom_factor (power_absorbs_pi hj hc hd).some⟩

/-- For products of nonzero Banach spaces and an infinite-dimensional
power, absorption and being a retract are equivalent. -/
theorem power_absorbs_pi_iff [∀ i, Nontrivial (X i)] (hj : ¬ FiniteDimensional ℝ (J → F)) :
    Nonempty (((J → F) × (∀ i, X i)) ≃ₜ (J → F)) ↔
      lift.{v} (card I) ≤ lift.{u} (card J) ∧
      ∀ i, lift.{z} (density (X i)) ≤ lift.{w} (density F) :=
  ⟨fun ⟨e⟩ ↦ (retractsFrom_factor e).bounds,
    fun ⟨hc, hd⟩ ↦ power_absorbs_pi hj hc hd⟩

end TopologyByExample.Banach
