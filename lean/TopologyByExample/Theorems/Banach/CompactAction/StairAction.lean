/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.DualAction
public import TopologyByExample.Theorems.Banach.Reflexivity.Separable
public import TopologyByExample.Theorems.Banach.CompactAction.Staircase
import TopologyByExample.Theorems.Banach.CompactAction.AsplundCurve

/-!
# A curve obstruction to Asplund models of compact actions

A weak-star model on an Asplund space induces a metric with separable
range on every continuous curve. Pointwise limits of translates of a
curve contract this metric. The staircase construction obstructs such
a model when translates can produce all scalar identifications of the
curve while retaining the distinct endpoint values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Topology TopologicalSpace Set

namespace TopologyByExample.Banach

universe u

variable {G : Type*} [Group G] [TopologicalSpace G] {X : Type u} [TopologicalSpace X]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Representability in the weak dual of a reflexive real space. -/
def HasReflexiveModel (a : G → X → X) : Prop :=
  ∃ (E : Type u) (_ : NormedAddCommGroup E) (_ : NormedSpace ℝ E)
    (π : StrongLinearAction G E) (α : X → StrongDual ℝ E),
    IsReflexive E ∧ IsWeakStarModel a π α

/-- Representability in the weak-star dual of an Asplund space. -/
def HasAsplundModel (a : G → X → X) : Prop :=
  ∃ (E : Type u) (_ : NormedAddCommGroup E) (_ : NormedSpace ℝ E)
    (π : StrongLinearAction G E) (α : X → StrongDual ℝ E),
    CompleteSpace E ∧ IsAsplund E ∧ IsWeakStarModel a π α

variable {a : G → X → X} {π : StrongLinearAction G E} {α : X → StrongDual ℝ E}

/-- Every reflexive model is an Asplund model. -/
theorem HasReflexiveModel.hasAsplundModel (h : HasReflexiveModel a) : HasAsplundModel a := by
  obtain ⟨E, _, _, π, α, hE, hα⟩ := h
  exact ⟨E, inferInstance, inferInstance, π, α, hE.completeSpace, hE.isAsplund, hα⟩

/-- Continuous curves have norm-separable image in an Asplund model. -/
theorem IsWeakStarModel.isSeparable_curve (h : IsWeakStarModel a π α)
    (hE : IsAsplund E) {r : ℝ → X} (hr : Continuous r) :
    IsSeparable (range (α ∘ r)) :=
  hE.isSeparable_weakStar_range (fun v ↦ (h.continuous v).comp hr)

/-- Weak limits of translates contract the dual norm distance. -/
theorem IsWeakStarModel.dist_le_of_tendsto (h : IsWeakStarModel a π α)
    {I : Type*} {l : Filter I} [l.NeBot] {g : I → G} {x y z w : X}
    (hx : Tendsto (fun i ↦ a (g i) x) l (𝓝 z)) (hy : Tendsto (fun i ↦ a (g i) y) l (𝓝 w)) :
    dist (α z) (α w) ≤ dist (α x) (α y) := by
  rw [dist_eq_norm, dist_eq_norm]
  refine ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun v ↦ ?_
  have ht := (((h.continuous v).tendsto _).comp hx).sub (((h.continuous v).tendsto _).comp hy)
  refine le_of_tendsto ht.norm (Eventually.of_forall fun i ↦ ?_)
  simp only [Function.comp_apply, h.equivariant]
  exact ((α x - α y).le_opNorm _).trans_eq (congrArg _ ((π.act (g i)⁻¹).norm_map v))

/-- A compact action has no Asplund model if all scalar identifications
of one curve can be realized by pointwise limits of translates. -/
theorem not_hasAsplundModel_of_curve {r : ℝ → X} (hr : Continuous r)
    (p : C(ℝ, ℝ) → ℝ → X) (g : C(ℝ, ℝ) → ℕ → G)
    (hl : ∀ i t, Tendsto (fun n ↦ a (g i n) (r t)) atTop (𝓝 (p i t)))
    (hf : ∀ i : C(ℝ, ℝ), ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
      i s = i t → p i s = p i t)
    (hd : ∀ i : C(ℝ, ℝ), i 0 = 0 → i 1 = 1 → p i 0 ≠ p i 1) : ¬HasAsplundModel a := by
  rintro ⟨E, _, _, π, α, _, hE, hα⟩
  obtain ⟨i, hi₀, hi₁, hi⟩ := Staircase.exists_staircase
    (hα.isSeparable_curve hE hr) (StrongDual ℝ E)
  have he := hi (α ∘ p i) (fun s t ↦ hα.dist_le_of_tendsto (hl i s) (hl i t))
    (fun s hs t ht h ↦ congrArg α (hf i s hs t ht h))
  exact hd i hi₀ hi₁ (hα.injective he)

end TopologyByExample.Banach
