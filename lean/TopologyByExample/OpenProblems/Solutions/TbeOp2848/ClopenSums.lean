/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Homeomorphisms built from discrete sums

These gluing and absorption lemmas are used for the transversals in Question 1.1 of Buzyakova
and West.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

open Set Topology Function

/-- An injective map out of a discrete sum is an open embedding if each slice is one. -/
theorem openEmbedding_of_slices {ι A X : Type*} [TopologicalSpace ι] [DiscreteTopology ι]
    [TopologicalSpace A] [TopologicalSpace X] (g : ι × A → X) (hi : Injective g)
    (ho : ∀ i, IsOpenEmbedding (fun a => g (i, a))) : IsOpenEmbedding g := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_prod_of_discrete_left.mpr (fun i => (ho i).continuous), hi, ?_⟩
  intro U hU
  have he : g '' U = ⋃ i, (fun a => g (i, a)) '' ((fun a => (i, a)) ⁻¹' U) := by
    ext x
    simp only [mem_image, mem_iUnion, mem_preimage, Prod.exists]
  rw [he]
  exact isOpen_iUnion fun i => (ho i).isOpenMap _ (hU.preimage (by fun_prop))

end TopologyByExample.OpenProblems.Solutions.TbeOp2848
