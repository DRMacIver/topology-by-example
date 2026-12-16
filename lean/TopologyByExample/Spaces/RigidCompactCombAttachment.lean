/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A rigid compact contractible space which is not locally connected

Crossing a connected space with the interval removes its cut points. The rigid
attachment construction then supplies a rigid space which retracts onto the
original space. Starting from the compact planar comb, the result is compact,
metrizable and contractible. It cannot be locally connected, since the comb is
its continuous image and every continuous surjection between compact Hausdorff
spaces is a quotient map.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Spaces.RigidCompactCombAttachment

/-- No point cuts the product of two nontrivial preconnected spaces. -/
theorem preconnected_punctured_product {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [PreconnectedSpace X] [PreconnectedSpace Y] [Nontrivial X] [Nontrivial Y] (p : X × Y) :
    IsPreconnected ({p}ᶜ : Set (X × Y)) := by
  obtain ⟨a, ha⟩ := exists_ne p.1
  obtain ⟨b, hb⟩ := exists_ne p.2
  let col (x : X) : Set (X × Y) := {x} ×ˢ univ
  let row (y : Y) : Set (X × Y) := univ ×ˢ {y}
  have hcol (x : X) : IsPreconnected (col x) := isPreconnected_singleton.prod isPreconnected_univ
  have hrow (y : Y) : IsPreconnected (row y) := isPreconnected_univ.prod isPreconnected_singleton
  have hC {x} (hx : x ≠ p.1) : col x ⊆ {p}ᶜ := by
    rintro z hz rfl
    exact hx (mem_singleton_iff.1 hz.1).symm
  have hR {y} (hy : y ≠ p.2) : row y ⊆ {p}ᶜ := by
    rintro z hz rfl
    exact hy (mem_singleton_iff.1 hz.2).symm
  apply isPreconnected_of_forall (a, b)
  rintro ⟨x, y⟩ hxy
  by_cases hx : x = p.1
  · have hy : y ≠ p.2 := fun h ↦ hxy (Prod.ext hx h)
    refine ⟨col a ∪ row y, union_subset (hC ha) (hR hy), Or.inl ⟨rfl, trivial⟩,
      Or.inr ⟨trivial, rfl⟩, (hcol a).union (a, y) ⟨rfl, trivial⟩ ⟨trivial, rfl⟩ (hrow y)⟩
  · refine ⟨row b ∪ col x, union_subset (hR hb) (hC hx), Or.inl ⟨trivial, rfl⟩,
      Or.inr ⟨rfl, trivial⟩, (hrow b).union (x, b) ⟨trivial, rfl⟩ ⟨rfl, trivial⟩ (hcol x)⟩

/-- An infinite separable Hausdorff space has an injective dense sequence. -/
private theorem dense_injection (X : Type*) [TopologicalSpace X] [SeparableSpace X]
    [T1Space X] [Infinite X] : ∃ d : ℕ → X, Injective d ∧ Dense (range d) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense X
  have : Countable S := hSc.to_subtype
  have : Infinite S := hSd.infinite.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ S) := nonempty_equiv_of_countable
  exact ⟨Subtype.val ∘ e, Subtype.val_injective.comp e.injective,
    by simpa [range_comp, e.surjective.range_eq] using hSd⟩

private theorem combProd_infinite : Infinite (CombSpace × unitInterval) :=
  have : Infinite unitInterval := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
  Infinite.of_injective (fun t : unitInterval ↦ (CombSpace.origin, t))
    (fun _ _ h ↦ congrArg Prod.snd h)

private theorem exists_combProdDenseSeq :
    ∃ d : ℕ → CombSpace × unitInterval, Injective d ∧ Dense (range d) :=
  let : Infinite (CombSpace × unitInterval) := combProd_infinite
  dense_injection (CombSpace × unitInterval)

/-- A chosen dense injection `ℕ → CombSpace × I`. -/
public noncomputable def combProdDenseSeq : ℕ → CombSpace × unitInterval :=
  exists_combProdDenseSeq.choose

private theorem combProdDenseSeq_injective : Injective combProdDenseSeq :=
  exists_combProdDenseSeq.choose_spec.1

private theorem combProdDenseSeq_dense : Dense (range combProdDenseSeq) :=
  exists_combProdDenseSeq.choose_spec.2

/-- A rigid, compact, contractible Polish space obtained by rigid attachment to
`CombSpace × I`. -/
public abbrev Space : Type := RigidAttachment (CombSpace × unitInterval) combProdDenseSeq

/-- `Space` is compact. -/
public theorem compactSpace : CompactSpace Space := RigidAttachment.compactSpace

/-- `Space` is Polish. -/
public theorem polishSpace : PolishSpace Space := RigidAttachment.polishSpace

/-- `Space` is separable. -/
public theorem separableSpace : SeparableSpace Space :=
  let := polishSpace; inferInstance

/-- `Space` is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  let := polishSpace; inferInstance

/-- `Space` is contractible. -/
public theorem contractibleSpace : ContractibleSpace Space := by
  have : ContractibleSpace unitInterval := PolishSpaces.unitInterval_contractible
  exact RigidAttachment.contractibleSpace

/-- `Space` is rigid. -/
public theorem rigidSpace : RigidSpace Space :=
  RigidAttachment.rigidSpace preconnected_punctured_product
    combProdDenseSeq_injective combProdDenseSeq_dense

/-- `Space` is not locally connected. -/
public theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Space := by
  let r : Space → CombSpace := Prod.fst ∘ RigidAttachment.baseRetract
  have hr : Continuous r := continuous_fst.comp RigidAttachment.baseRetract.continuous
  have hs : Surjective r := fun x ↦ ⟨RigidAttachment.baseIncl (d := combProdDenseSeq) (x, 0), rfl⟩
  have : CompactSpace Space := compactSpace
  intro hl
  exact CombSpace.not_locallyConnectedSpace
    ((IsQuotientMap.of_surjective_continuous hs hr).isCoinducing.locallyConnectedSpace)

/-- A rigid, compact, contractible Polish space with no local connectedness. -/
public theorem exists_rigid_compact_contractible_not_locallyConnected :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ PolishSpace Y ∧
      ContractibleSpace Y ∧ RigidSpace Y ∧ ¬LocallyConnectedSpace Y :=
  ⟨Space, inferInstance, compactSpace, polishSpace, contractibleSpace, rigidSpace,
    not_locallyConnectedSpace⟩

end TopologyByExample.Spaces.RigidCompactCombAttachment
