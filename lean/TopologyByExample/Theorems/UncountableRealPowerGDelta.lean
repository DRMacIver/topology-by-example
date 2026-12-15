/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# A contractible topological group that is not perfectly normal

The witness is the product `ℝ → ℝ` of continuum many real lines. It is a topological additive
group and a real topological vector space, hence contractible. The zero function is not a Gδ
point: countably many neighbourhoods of zero each contain a basic box restricting finitely many
coordinates, so some coordinate `i` is restricted by none of them, and the indicator of `i`
lies in all of them. Hence the closed set `{0}` is not a Gδ set.

The results are in the namespace `TopologyByExample.UncountableRealPowerGDelta`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UncountableRealPowerGDelta

/-- In the product of uncountably many copies of `ℝ`, the singleton of the zero function is not a
Gδ set. -/
theorem not_isGδ_zero {ι : Type} [Uncountable ι] : ¬ IsGδ ({0} : Set (ι → ℝ)) := by
  classical
  rintro ⟨T, hTo, hTc, hT⟩
  have hbox : ∀ t ∈ T, ∃ I : Finset ι, ∃ u : ι → Set ℝ,
      (∀ a ∈ I, IsOpen (u a) ∧ (0 : ι → ℝ) a ∈ u a) ∧ (I : Set ι).pi u ⊆ t := by
    intro t ht
    have h0 : (0 : ι → ℝ) ∈ t := by
      have : (0 : ι → ℝ) ∈ ⋂₀ T := hT ▸ mem_singleton _
      exact this t ht
    exact isOpen_pi_iff.1 (hTo t ht) 0 h0
  choose! I u hIu hsub using hbox
  have hC : (⋃ t ∈ T, (I t : Set ι)).Countable :=
    hTc.biUnion fun t _ ↦ (I t).countable_toSet
  obtain ⟨i, hi⟩ : (⋃ t ∈ T, (I t : Set ι))ᶜ.Nonempty := by
    rw [nonempty_compl]
    intro h
    rw [h] at hC
    exact not_countable (countable_univ_iff.1 hC)
  have hmem : (Pi.single i 1 : ι → ℝ) ∈ ⋂₀ T := by
    intro t ht
    refine hsub t ht fun a ha ↦ ?_
    have hai : a ≠ i := by
      rintro rfl
      exact hi (mem_iUnion₂.2 ⟨t, ht, ha⟩)
    simpa [Pi.single_apply, hai] using (hIu t ht a ha).2
  rw [← hT, mem_singleton_iff] at hmem
  have := congrFun hmem i
  simp at this

end TopologyByExample.UncountableRealPowerGDelta
