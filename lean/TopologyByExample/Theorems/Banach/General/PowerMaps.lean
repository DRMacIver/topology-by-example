/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.Powers
public import TopologyByExample.Theorems.Banach.Power.Embedding

/-!
# Absorption, retractions and embeddings for arbitrary products of Fréchet spaces

Transport each factor independently. The index sets can have distinct
cardinalities and the factors on the source side may vary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

section Transport

variable {A B C D : Type*} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace C] [TopologicalSpace D]

theorem RetractsFrom.transport (h : RetractsFrom A B) (a : A ≃ₜ C) (b : B ≃ₜ D) :
    RetractsFrom C D := by
  obtain ⟨i, r, hi, hr, he⟩ := h
  exact ⟨b ∘ i ∘ a.symm, a ∘ r ∘ b.symm, b.isEmbedding.comp (hi.comp a.symm.isEmbedding),
    a.continuous.comp (hr.comp b.symm.continuous), fun x ↦ by simp [he _]⟩

theorem retractsFrom_congr (a : A ≃ₜ C) (b : B ≃ₜ D) :
    RetractsFrom A B ↔ RetractsFrom C D :=
  ⟨fun h ↦ h.transport a b, fun h ↦ h.transport a.symm b.symm⟩

theorem exists_embedding_congr (a : A ≃ₜ C) (b : B ≃ₜ D) :
    (∃ f : A → B, IsEmbedding f) ↔ ∃ g : C → D, IsEmbedding g := by
  constructor
  · rintro ⟨f, h⟩
    exact ⟨_, b.isEmbedding.comp (h.comp a.symm.isEmbedding)⟩
  rintro ⟨g, h⟩
  exact ⟨_, b.symm.isEmbedding.comp (h.comp a.isEmbedding)⟩

end Transport

open Cardinal

variable {I : Type u} {J : Type v} {X : I → Type w} {Y : Type z}
  [∀ i, AddCommGroup (X i)] [∀ i, Module ℝ (X i)] [∀ i, TopologicalSpace (X i)]
  [∀ i, IsTopologicalAddGroup (X i)] [∀ i, ContinuousSMul ℝ (X i)]
  [∀ i, LocallyConvexSpace ℝ (X i)] [∀ i, IsCompletelyMetrizableSpace (X i)]
  [AddCommGroup Y] [Module ℝ Y] [TopologicalSpace Y] [IsTopologicalAddGroup Y]
  [ContinuousSMul ℝ Y] [LocallyConvexSpace ℝ Y] [IsCompletelyMetrizableSpace Y]
  [∀ i, Nontrivial (X i)]

/-- Model all factors at once, keeping their densities and nontriviality. -/
theorem frechet_product_model :
    ∃ (E : I → Type w) (_ : ∀ i, NormedAddCommGroup (E i)) (_ : ∀ i, NormedSpace ℝ (E i))
      (_ : ∀ i, CompleteSpace (E i)) (_ : ∀ i, Nontrivial (E i)),
      Nonempty ((∀ i, X i) ≃ₜ (∀ i, E i)) ∧ ∀ i, density (X i) = density (E i) := by
  choose E n m c h using fun i ↦ frechet_banach_model (X i)
  let e (i : I) := (h i).some
  exact ⟨E, n, m, c, fun i ↦ (e i).injective.nontrivial, ⟨Homeomorph.piCongrRight e⟩,
    fun i ↦ density_homeomorph (e i)⟩

/-- A product of nontrivial Fréchet spaces embeds as a retract of an
infinite-dimensional power exactly under the separate index and density bounds. -/
theorem frechet_retractsFrom_power_iff (hj : ¬ FiniteDimensional ℝ (J → Y)) :
    RetractsFrom (∀ i, X i) (J → Y) ↔
      lift.{v} (card I) ≤ lift.{u} (card J) ∧
      ∀ i, lift.{z} (density (X i)) ≤ lift.{w} (density Y) := by
  obtain ⟨E, _, _, _, _, ⟨a⟩, hd⟩ := frechet_product_model (X := X)
  obtain ⟨F, _, _, _, ⟨b⟩⟩ := frechet_banach_model Y
  let t : (J → Y) ≃ₜ (J → F) := Homeomorph.piCongrRight fun _ ↦ b
  have hi := hj.imp (dimensional_invariants t).1.mpr
  rw [retractsFrom_congr a t, retractsFrom_power_iff hi, density_homeomorph b]
  simp only [hd]

/-- The retraction criterion is also the criterion for product absorption. -/
theorem frechet_power_absorbs_pi_iff (hj : ¬ FiniteDimensional ℝ (J → Y)) :
    Nonempty (((J → Y) × (∀ i, X i)) ≃ₜ (J → Y)) ↔
      lift.{v} (card I) ≤ lift.{u} (card J) ∧
      ∀ i, lift.{z} (density (X i)) ≤ lift.{w} (density Y) := by
  obtain ⟨E, _, _, _, _, ⟨a⟩, hd⟩ := frechet_product_model (X := X)
  obtain ⟨F, _, _, _, ⟨b⟩⟩ := frechet_banach_model Y
  let t : (J → Y) ≃ₜ (J → F) := Homeomorph.piCongrRight fun _ ↦ b
  have hi := hj.imp (dimensional_invariants t).1.mpr
  rw [nonempty_homeomorph_congr (t.prodCongr a) t, power_absorbs_pi_iff hi,
    density_homeomorph b]
  simp only [hd]

/-- For ordinary embeddings either the target index or the target factor
can provide the density needed by an individual source factor. -/
theorem frechet_embeds_pi_power_iff (hj : ¬ FiniteDimensional ℝ (J → Y)) :
    (∃ f : (∀ i, X i) → J → Y, IsEmbedding f) ↔
      lift.{v} (card I) ≤ lift.{u} (card J) ∧
      ∀ i, lift.{v} (density (X i)) ≤ lift.{w} (card J) ∨
        lift.{z} (density (X i)) ≤ lift.{w} (density Y) := by
  obtain ⟨E, _, _, _, _, ⟨a⟩, hd⟩ := frechet_product_model (X := X)
  obtain ⟨F, _, _, _, ⟨b⟩⟩ := frechet_banach_model Y
  let t : (J → Y) ≃ₜ (J → F) := Homeomorph.piCongrRight fun _ ↦ b
  have hi := hj.imp (dimensional_invariants t).1.mpr
  rw [exists_embedding_congr a t, embeds_pi_power_iff hi, density_homeomorph b]
  simp only [hd]

end TopologyByExample.Banach
