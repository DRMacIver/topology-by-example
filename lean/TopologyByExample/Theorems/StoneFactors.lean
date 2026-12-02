/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StonePower
public import TopologyByExample.Theorems.ClosedDiscreteNaturals
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# The factor obstruction for normal products

A normal product of nonempty T1 spaces has at most countably many factors
which fail countable compactness. Closed copies of the discrete naturals in
the exceptional factors would otherwise embed an uncountable nonnormal power
as a closed subspace of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- Stone's factor obstruction for arbitrary normal products of nonempty T1 spaces. -/
theorem countable_non_countablyCompact_factors_of_normal_pi
    {ι : Type*} (X : ι → Type*) [∀ i, TopologicalSpace (X i)]
    [∀ i, T1Space (X i)] [∀ i, Nonempty (X i)] [NormalSpace (∀ i, X i)] :
    {i | ¬CountablyCompactSpace (X i)}.Countable := by
  classical
  let B : Set ι := {i | ¬CountablyCompactSpace (X i)}
  by_contra hcount
  have hB : ¬Countable B := fun h ↦ hcount (countable_coe_iff.1 h)
  have hex (i : B) := exists_isClosedEmbedding_nat_of_not_countablyCompact i.property
  choose f hf using hex
  have hprod : IsClosedEmbedding (Pi.map f) := IsClosedEmbedding.piMap hf
  let e := Homeomorph.piEquivPiSubtypeProd (fun i ↦ i ∈ B) X
  let q : ∀ i : {i // i ∉ B}, X i := fun _ ↦ Classical.choice inferInstance
  have hslice : IsClosedEmbedding (fun a : (∀ i : B, X i) ↦ (a, q)) :=
    .of_continuous_injective_isClosedMap (continuous_id.prodMk continuous_const)
      (fun _ _ h ↦ congrArg Prod.fst h) (isClosedMap_prodMk_right q)
  have he := e.symm.isClosedEmbedding.comp (hslice.comp hprod)
  exact StoneProduct.not_normalSpace hB he.normalSpace

end TopologyByExample
