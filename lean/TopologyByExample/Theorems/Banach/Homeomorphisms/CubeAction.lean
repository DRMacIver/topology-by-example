/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Homeomorphisms.CubeSimple
public import TopologyByExample.Theorems.Banach.Universal.UniversalGroup
public import TopologyByExample.Theorems.Banach.Universal.HeisenbergEmbedding

/-!
# Nontrivial isometric actions of the homeomorphism group of the Hilbert cube

Topological simplicity makes every nontrivial continuous action faithful.
Universality then lets us restrict to the Heisenberg group of a separable
space with separable dual. The vector subgroup acts by a strong operator
embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach.HomeomorphismGroup

attribute [local instance] homeomorphTopology

/-- A continuous action on a Hausdorff space is faithful or trivial. -/
theorem injective_of_nontrivial {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {π : (Cube ≃ₜ Cube) → Y → Y} (h₁ : ∀ y, π 1 y = y)
    (hm : ∀ a b y, π (a * b) y = π a (π b y))
    (hc : ∀ y, Continuous fun g ↦ π g y)
    {g : Cube ≃ₜ Cube} {y : Y} (hne : π g y ≠ y) : Function.Injective π := by
  let N : Subgroup (Cube ≃ₜ Cube) :=
    { carrier := {a | ∀ v, π a v = v}
      one_mem' := h₁
      mul_mem' := fun {a b} ha hb v ↦ by rw [hm, hb, ha]
      inv_mem' := fun {a} ha v ↦ by
        have he := hm a a⁻¹ v
        rw [mul_inv_cancel, h₁, ha] at he
        exact he.symm }
  have : N.Normal := by
    constructor
    intro a ha b v
    change ∀ v, π a v = v at ha
    rw [hm, hm, ha, ← hm, mul_inv_cancel, h₁]
  have hcl : IsClosed (N : Set (Cube ≃ₜ Cube)) := by
    change IsClosed {a | ∀ v, π a v = v}
    simp only [ofPred_forall]
    exact isClosed_iInter fun v ↦ isClosed_eq (hc v) continuous_const
  intro a b he
  by_contra hab
  have hmem : a⁻¹ * b ∈ N := by
    intro v
    rw [hm, ← he, ← hm, inv_mul_cancel, h₁]
  have ht := eq_top_of_closed_normal hcl hmem (mt inv_mul_eq_one.mp hab)
  have hg : g ∈ N := ht.symm ▸ Subgroup.mem_top _
  exact hne (hg y)

/-- A nontrivial continuous isometric action restricts to strong operator
embeddings of the additive groups of all separable spaces with separable dual. -/
theorem exists_embedding_of_nontrivial_action {V : Type*} [NormedAddCommGroup V]
    {π : (Cube ≃ₜ Cube) → V → V} (h₁ : ∀ y, π 1 y = y)
    (hm : ∀ a b y, π (a * b) y = π a (π b y))
    (hi : ∀ a, Isometry (π a)) (hc : ∀ y, Continuous fun g ↦ π g y)
    {g : Cube ≃ₜ Cube} {y : V} (hne : π g y ≠ y)
    (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E]
    [SeparableSpace (StrongDual ℝ E)] :
    ∃ e : Multiplicative E →* (Cube ≃ₜ Cube), Continuous e ∧ IsEmbedding (π ∘ e) := by
  have hinj := injective_of_nontrivial h₁ hm hc hne
  obtain ⟨f, hf⟩ := exists_isEmbedding_homeomorph_hilbertCube (Heisenberg E)
  obtain ⟨v, hv⟩ : ∃ v, π (f (Heisenberg.central 1)) v ≠ v := by
    by_contra! he
    apply Heisenberg.central_one_ne (E := E)
    exact hf.injective (hinj (funext fun v ↦ by rw [map_one, h₁, he]))
  refine ⟨f.comp Heisenberg.left, hf.continuous.comp Heisenberg.continuous_left, ?_⟩
  exact Heisenberg.isEmbedding_left (π := π ∘ f) (by simpa using h₁)
    (fun a b v ↦ by simp only [Function.comp_apply, map_mul, hm])
    (fun a ↦ hi _) (fun v ↦ (hc v).comp hf.continuous) hv

end TopologyByExample.Banach.HomeomorphismGroup
