/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Risk
import Mathlib.Tactic.Linarith

/-!
# The uniform extension property

A complete metric target carrying a loss with quadratic midpoint improvement
has the uniform extension property. This property passes to uniform retracts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open scoped Uniformity SetRel NNReal

noncomputable section

/-- The extension property for maps on uniform subspaces. -/
def UniformInjective (Y : Type*) [UniformSpace Y] : Prop :=
  ∀ (X : Type) [UniformSpace X] (A : Set X) (f : A → Y), UniformContinuous f →
    ∃ g : X → Y, UniformContinuous g ∧ ∀ a : A, g a = f a

theorem UniformInjective.retract {Y Z : Type*} [UniformSpace Y] [UniformSpace Z]
    (h : UniformInjective Y) {j : Z → Y} {r : Y → Z} (hj : UniformContinuous j)
    (hr : UniformContinuous r) (he : Function.LeftInverse r j) :
    UniformInjective Z := by
  intro X _ A f hf
  obtain ⟨g, hg, heq⟩ := h X A (j ∘ f) (hj.comp hf)
  exact ⟨r ∘ g, hr.comp hg, fun a ↦ congrArg r (heq a) |>.trans (he _)⟩

/-- Complete targets admitting a loss with the midpoint estimate are uniformly injective. -/
theorem Loss.uniformInjective {Y : Type*} [MetricSpace Y] [CompleteSpace Y] [Nonempty Y]
    (L : Loss Y) : UniformInjective Y := by
  intro X _ A f hf
  cases isEmpty_or_nonempty A with
  | inl h =>
    obtain ⟨y⟩ := ‹Nonempty Y›
    exact ⟨fun _ ↦ y, uniformContinuous_const, fun a ↦ isEmptyElim a⟩
  | inr h =>
    obtain ⟨C⟩ := exists_control hf fun a b ↦ L.dist_le_one (f a) (f b)
    choose g hg using C.exists_best L
    refine ⟨g, ?_, fun a ↦ C.best_eq L (hg a)⟩
    refine Metric.uniformity_basis_dist.tendsto_right_iff.mpr fun ε hε ↦ ?_
    filter_upwards [C.small (ε ^ 2 / 4) (div_pos (sq_pos_of_pos hε) (by norm_num))] with p hp
    nlinarith only [hε, hp, C.best_close L (hg p.1) (hg p.2)]

end
end TopologyByExample.InjectiveGroup
