/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# First countability of orders without long monotone sequences

If a strict lower ray has no countable cofinal subset, recursion through
the countable ordinals gives a strictly increasing sequence of length `ω₁`.
Apply the same argument in the dual order to the strict upper rays.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.WindowCone

private theorem cofinal_Iio {L : Type} [LinearOrder L]
    (h : ∀ f : OmegaOne → L, ¬ StrictMono f) (x : L) :
    ∃ s ⊆ Iio x, s.Countable ∧ ∀ b < x, ∃ c ∈ s, b ≤ c := by
  by_contra hc
  have step : ∀ a : OmegaOne, ∀ p : Iio a → Iio x, ∃ y : Iio x, ∀ i, p i < y := by
    intro a p
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    by_contra hn
    push Not at hn
    apply hc
    refine ⟨range (fun i ↦ (p i).val), ?_, countable_range _, ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact (p i).property
    · intro b hb
      obtain ⟨i, hi⟩ := hn ⟨b, hb⟩
      exact ⟨_, mem_range_self i, hi⟩
  choose g hg using step
  let f : OmegaOne → Iio x := wellFounded_lt.fix fun a rec ↦
    g a (fun i ↦ rec i.val i.property)
  have hf (a : OmegaOne) : f a = g a (fun i ↦ f i.val) := by
    dsimp only [f]
    rw [WellFounded.fix_eq]
  apply h (fun a ↦ (f a).val)
  intro a b hab
  change f a < f b
  rw [hf b]
  exact hg b (fun i ↦ f i.val) ⟨a, hab⟩

/-- A linearly ordered space without strictly increasing or decreasing
sequences of length `ω₁` is first countable. -/
theorem first_of_no_long_sequence {L : Type} [LinearOrder L] [TopologicalSpace L]
    [OrderTopology L] (h : ∀ f : OmegaOne → L, ¬ StrictMono f)
    (k : ∀ f : OmegaOne → L, ¬ StrictAnti f) : FirstCountableTopology L := by
  refine firstCountableTopology_of_countable_cofinal (cofinal_Iio h) ?_
  intro x
  obtain ⟨s, hs, hc, he⟩ := cofinal_Iio (L := Lᵒᵈ) k (OrderDual.toDual x)
  exact ⟨s, hs, hc, fun b hb ↦ he (OrderDual.toDual b) hb⟩

end TopologyByExample.WindowCone
