/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Maps.Basic
public import TopologyByExample.Theorems.StonePower

/-!
# `TopologyByExample.Theorems.StoneFactors`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClosedDiscreteNaturals
section _Consolidated_001

/-!
# Closed copies of the naturals from failure of countable compactness

A T1 space that is not countably compact has an infinite set without an
accumulation point. Every subset of that set is closed. Selecting a countably
infinite subset therefore gives a closed embedding of the discrete naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- Failure of countable compactness in a T1 space supplies a closed discrete
copy of the naturals. -/
theorem exists_isClosedEmbedding_nat_of_not_countablyCompact
    {X : Type*} [TopologicalSpace X] [T1Space X] (hX : ¬CountablyCompactSpace X) :
    ∃ f : ℕ → X, IsClosedEmbedding f := by
  classical
  have hex : ∃ S : Set X, S.Infinite ∧ ∀ x, ¬AccPt x (𝓟 S) := by
    by_contra! hn
    apply hX
    apply isCountablyCompact_univ_iff.1
    apply isCountablyCompact_iff_infinite_subset_has_accPt.2
    intro S _ hS
    obtain ⟨x, hx⟩ := hn S hS
    exact ⟨x, mem_univ x, hx⟩
  obtain ⟨S, hS, hno⟩ := hex
  let : Infinite S := hS.to_subtype
  let e : ℕ ↪ S := Infinite.natEmbedding S
  let f : ℕ → X := fun n ↦ (e n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hclosed (A : Set X) (hAS : A ⊆ S) : IsClosed A := by
    apply isClosed_iff_accPt.2
    intro x hx
    exact False.elim (hno x (hx.mono (principal_mono.2 hAS)))
  refine ⟨f, .of_continuous_injective_isClosedMap continuous_of_discreteTopology hf ?_⟩
  intro A _
  apply hclosed
  rintro _ ⟨n, _, rfl⟩
  exact (e n).property

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.StoneFactors
section _Consolidated_002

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

end
end _Consolidated_002
