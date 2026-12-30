/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties

/-!
# Convergent selections of neighbourhoods

In a Dieudonné complete space convergence can be tested by allowing
a new choice of values inside arbitrarily prescribed neighbourhoods.
The limit of a selection need not be specified in advance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X I : Type*} {F : Filter I} [F.NeBot] {x : I → X}

/-- A map admitting a convergent selection for every choice of neighbourhoods
is Cauchy for every compatible uniformity. -/
theorem cauchy_of_convergent_selections [UniformSpace X]
    (h : ∀ U : I → Set X, (∀ i, U i ∈ 𝓝 (x i)) →
      ∃ (y : I → X) (p : X), (∀ i, y i ∈ U i) ∧ Tendsto y F (𝓝 p)) :
    Cauchy (map x F) := by
  refine cauchy_iff.mpr ⟨inferInstance, fun V hv ↦ ?_⟩
  obtain ⟨W, hw, hs, hsub⟩ := comp_comp_symm_mem_uniformity_sets hv
  obtain ⟨y, p, hy, ht⟩ := h _ fun i ↦ SetRel.ball_mem_nhds (x i) hw
  obtain ⟨S, hm, hd⟩ := (cauchy_iff.mp ht.cauchy_map).2 W hw
  refine ⟨x '' (y ⁻¹' S), image_mem_map (mem_map.mp hm), ?_⟩
  rintro ⟨_, _⟩ ⟨⟨i, hi, rfl⟩, ⟨j, hj, rfl⟩⟩
  exact hsub ⟨y j, ⟨y i, SetRel.symm W (hy i), hd ⟨hi, hj⟩⟩, hy j⟩

/-- In a Dieudonné complete space, a map converges along a proper filter
iff there are convergent selections in all its neighbourhood assignments. -/
theorem converges_iff_selections [t : TopologicalSpace X] [h : DieudonneCompleteSpace X] :
    (∃ p : X, Tendsto x F (𝓝 p)) ↔ ∀ U : I → Set X, (∀ i, U i ∈ 𝓝 (x i)) →
      ∃ (y : I → X) (p : X), (∀ i, y i ∈ U i) ∧ Tendsto y F (𝓝 p) := by
  constructor
  · rintro ⟨p, hp⟩ U hu
    exact ⟨x, p, fun i ↦ mem_of_mem_nhds (hu i), hp⟩
  intro hx
  obtain ⟨u, rfl, hc⟩ := h.out
  exact hc.complete (cauchy_of_convergent_selections hx)

end TopologyByExample.Independence
