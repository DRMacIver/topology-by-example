/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SolomonVariantDouble

/-!
# Failures of normality for the repeated levels

The ultrafilter trace reflects normality back to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Replacing isolated points by countably many copies reflects normality. -/
theorem IsolatedLevels.normalSpace_of_repeated {X : Type*} [TopologicalSpace X]
    (D : Set X) (hd : ∀ x ∈ D, IsOpen ({x} : Set X)) [NormalSpace (Space D)] :
    NormalSpace X := by
  constructor
  intro A B ha hb h
  obtain ⟨U,V,hu,hv,hau,hbv,huv⟩ := normal_separation (ha.preimage (continuous_proj D))
    (hb.preimage (continuous_proj D)) (h.preimage _)
  refine ⟨trace D U,trace D V,isOpen_trace D hd hu,isOpen_trace D hd hv,?_,?_,?_⟩
  · rw [← trace_preimage D A]
    exact trace_mono D hau
  · rw [← trace_preimage D B]
    exact trace_mono D hbv
  have hm : trace D U ⊆ trace D Vᶜ := trace_mono D fun _ hz ↦ disjoint_left.mp huv hz
  rw [trace_compl] at hm
  exact disjoint_left.mpr fun _ hx ↦ hm hx

/-- The repeated Solomon levels are not normal. -/
theorem SolomonVariant.not_normalSpace : ¬NormalSpace SolomonVariant.Space := by
  intro h
  exact SolomonScattered.not_normalSpace
    (IsolatedLevels.normalSpace_of_repeated SolomonVariant.reservoir
      fun _ hx ↦ SolomonVariant.isOpen_singleton_of_mem hx)

/-- The double contains the repeated levels as a closed subspace. -/
theorem SolomonVariantDouble.not_normalSpace : ¬NormalSpace SolomonVariantDouble.Space := by
  intro h
  exact SolomonVariant.not_normalSpace
    (DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement).normalSpace

end TopologyByExample
