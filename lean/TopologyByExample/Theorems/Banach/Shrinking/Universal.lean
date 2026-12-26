/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Limit
public import TopologyByExample.Theorems.Banach.Shrinking.Diagonal
public import TopologyByExample.Theorems.Banach.Shrinking.SmallFibres
public import TopologyByExample.Theorems.Banach.Shrinking.Interval

/-!
# Closed embeddings into an infinite-dimensional Banach space

The only size restriction on the complete metric source is that its
weight be at most the density of the target. No separability hypothesis
is needed on either space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

open Shrinking

universe u

variable {M X : Type u} [MetricSpace M] [NormedAddCommGroup X] [NormedSpace ℝ X]
  [CompleteSpace X]

/-- Absorbing the extra coordinates gives arbitrarily close approximations
with small inverse images at one scale. -/
theorem canApproximate_of_weight_le (hi : ¬ FiniteDimensional ℝ X)
    (hweight : Cardinals.weight M ≤ Cardinals.density X) :
    CanApproximate (fun f : M → X ↦ Continuous f) := by
  intro f hf U ho hd ε hε
  obtain ⟨U', hu, hu', hc⟩ := refine_two ho hd
  obtain ⟨g, hg, hh, he⟩ := exists_small_fibres_approximation hi hweight hf hu hu' hε
  obtain ⟨e, hm⟩ := near_fst_lines hi U' hu hu'
  refine ⟨e ∘ g, e.continuous.comp hg, e.continuous.comp hg, fun x ↦
    hc (hh x) (hm (g x)), fun y ↦ ?_⟩
  obtain ⟨V, hv, hw⟩ := he (e.symm y)
  refine ⟨e.symm ⁻¹' V, e.symm.continuous.continuousAt.preimage_mem_nhds hv,
    fun a b ha hb ↦ hw a b ?_ ?_⟩
  · simpa using ha
  · simpa using hb

/-- Every continuous map from a completely metrized space of suitable
weight can be approximated by closed embeddings. -/
theorem exists_isClosedEmbedding_approximation [CompleteSpace M] (hi : ¬ FiniteDimensional ℝ X)
    (hweight : Cardinals.weight M ≤ Cardinals.density X) {f : M → X} (hf : Continuous f)
    {U : Set (X × X)} (ho : IsOpen U) (hd : ∀ y, (y, y) ∈ U) :
    ∃ g : M → X, IsClosedEmbedding g ∧ ∀ x, (f x, g x) ∈ U := by
  obtain ⟨g, hg, hu, -⟩ := (canApproximate_of_weight_le hi hweight).exists_isClosedEmbedding
    hf hf ho hd
  exact ⟨g, hg, hu⟩

end TopologyByExample.Banach
