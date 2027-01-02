/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCountableBases
public import TopologyByExample.Theorems.AlphaChoice.Neighbourhoods
public import TopologyByExample.Theorems.AlphaChoice.Supports
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Countable restrictions of the W-game

Winning on every countable subspace means that each of these subspaces
is second countable. In the presence of countable tightness this
implies Fréchet–Urysohn closure. The α₁ consequence is unconditional.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.WSpace

open Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Three equivalent tests on countable subspaces. -/
theorem countable_tests (X : Type*) [TopologicalSpace X] :
    List.TFAE [∀ D : Set X, D.Countable → WSpace D,
      ∀ D : Set X, D.Countable → FirstCountableTopology D,
      ∀ D : Set X, D.Countable → SecondCountableTopology D] := by
  tfae_have 1 → 2 := by
    intro h D hd
    have := h D hd
    have := hd.to_subtype
    have := frechet (X := D)
    exact ⟨fun x ↦ Choice.markov_iff_first.mp
      (Choice.history_iff_markov.mp (Choice.history_of_w x))⟩
  tfae_have 2 → 3 := by
    intro h D hd
    have := h D hd
    have := hd.to_subtype
    infer_instance
  tfae_have 3 → 1 := by
    intro h D hd
    have := h D hd
    exact of_first
  tfae_finish

/-- The α₁ consequence of W only requires winning strategies on
countable subspaces. -/
theorem one_of_countable (h : ∀ D : Set X, D.Countable → WSpace D) : Space .one X :=
  one_of_countable_bases (((countable_tests X).out 1 2).mp h)

/-- With countable tightness, strategies on countable subspaces
already suffice for Fréchet selection. -/
theorem frechet_of_countable [ht : CountablyTightSpace X]
    (h : ∀ D : Set X, D.Countable → WSpace D) : FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  obtain ⟨C, hc, hd, hm⟩ := ht.out A x hx
  let D := insert x C
  let y : D := ⟨x, mem_insert _ _⟩
  have := h D (hd.insert _)
  have := frechet (X := D)
  have he : y ∈ closure ((Subtype.val : D → X) ⁻¹' C) := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image,
      image_preimage_eq_of_subset]
    · exact hm
    exact fun z hz ↦ ⟨⟨z, subset_insert x C hz⟩, rfl⟩
  obtain ⟨a, ha, hl⟩ := mem_closure_iff_seq_limit.mp he
  exact ⟨fun n ↦ (a n).val, fun n ↦ hc (ha n), (continuous_subtypeVal.tendsto y).comp hl⟩

end TopologyByExample.WSpace
