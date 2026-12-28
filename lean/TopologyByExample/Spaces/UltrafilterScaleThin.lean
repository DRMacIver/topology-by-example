/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleRows
public import TopologyByExample.Spaces.UltrafilterScaleBounded

/-!
# Thinning an unbounded family modulo an ultrafilter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

/-- Unboundedness of a family of enumerations modulo an ultrafilter. -/
def Escapes (U : Filter ℕ) (F : Set (ℕ → ℕ)) : Prop :=
  ¬∃ g, ∀ f ∈ F, f ≤ᶠ[U] g

/-- With a dominating family of size ℵ₁, thin to an uncountable family
whose members exceed each bound modulo U with only countably many exceptions. -/
theorem thin_along (hd : dominatingNumber = ℵ₁) (U : Ultrafilter ℕ)
    (hu : (U : Filter ℕ) ≤ atTop) {F : Set (ℕ → ℕ)}
    (hm : ∀ f ∈ F, StrictMono f) (he : Escapes U F) :
    ∃ A : Family, A.members ⊆ F ∧ ¬A.members.Countable ∧ A.FastAlong U := by
  obtain ⟨d, hd'⟩ := dominating_rows hd
  have step (a : BoundingIndex) : ∃ f ∈ F, ∀ b ≤ a, ∀ᶠ n in U, d b n < f n := by
    obtain ⟨g, hg⟩ := bound_to hd d a
    obtain ⟨f, hf, hn⟩ : ∃ f ∈ F, ¬f ≤ᶠ[(U : Filter ℕ)] g := by
      by_contra! h
      exact he ⟨g, h⟩
    refine ⟨f, hf, fun b hb ↦ ?_⟩
    have hfg : ∀ᶠ n in U, ¬f n ≤ g n := Ultrafilter.eventually_not.mpr hn
    filter_upwards [hfg, (hg b hb).filter_mono hu] with n h₁ h₂
    exact h₂.trans_lt (lt_of_not_ge h₁)
  choose f hf hh using step
  obtain ⟨A, ha, huc, hq⟩ := quick_family hd hu hd' f (fun a ↦ hm _ (hf a)) hh
  exact ⟨A, ha ▸ range_subset_iff.mpr hf, huc, hq⟩

end TopologyByExample.MichaelScale
