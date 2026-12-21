/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InducedGroup
public import TopologyByExample.Theorems.InducedStages

/-!
# Stages in the kernel of the induced projection

Take the stages of the original shift kernel in each coset and embed
their restricted product into the semidirect product. The first factor
is exactly the kernel of the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.Copies.Induced

/-- The kernel of the projection to the acting group is exhausted by stages
with disjoint commuting conjugates. -/
public theorem stages {K : Type} [Group K] [Countable K] (t : K)
    (ht : ∀ n : ℤ, t ^ n = 1 → n = 0) :
    ∃ T : Stages (W t ht), ∀ w, w ∈ (p t ht).ker ↔ ∃ i, w ∈ T.H i := by
  obtain ⟨R, hr⟩ := Gates.extension.toStages.restrict _ Gates.extension.exhaust
  obtain ⟨S, hs⟩ := R.finiteSupport hr (finiteSupport (Index t)) (fun _ ↦ Iff.rfl)
  obtain ⟨T, he⟩ := S.embed hs (SemidirectProduct.inl : B (Index t) →* W t ht)
    SemidirectProduct.inl_injective
  rw [SemidirectProduct.range_inl_eq_ker_rightHom] at he
  exact ⟨T, he⟩

end TopologyByExample.Copies.Induced
