/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.CombSpace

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

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4905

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

/-- A rigid, compact, contractible Polish space with no local connectedness. -/
theorem exists_rigid_compact_contractible_not_locallyConnected :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactSpace Y ∧ PolishSpace Y ∧
      ContractibleSpace Y ∧ RigidSpace Y ∧ ¬LocallyConnectedSpace Y := by
  let K := CombSpace × unitInterval
  have : ContractibleSpace unitInterval := PolishSpaces.unitInterval_contractible
  have : Infinite K := Infinite.of_injective (fun t : unitInterval ↦ (CombSpace.origin, t))
    (fun _ _ h ↦ congrArg Prod.snd h)
  obtain ⟨d, hi, hd⟩ := dense_injection K
  let Y := RigidAttachment K d
  let r : Y → CombSpace := Prod.fst ∘ RigidAttachment.baseRetract
  have hr : Continuous r := continuous_fst.comp RigidAttachment.baseRetract.continuous
  have hs : Surjective r := fun x ↦ ⟨RigidAttachment.baseIncl (d := d) (x, 0), rfl⟩
  have : CompactSpace Y := RigidAttachment.compactSpace
  refine ⟨Y, inferInstance, inferInstance, RigidAttachment.polishSpace,
    RigidAttachment.contractibleSpace,
    RigidAttachment.rigidSpace preconnected_punctured_product hi hd, fun hl ↦ ?_⟩
  exact CombSpace.not_locallyConnectedSpace
    ((IsQuotientMap.of_surjective_continuous hs hr).isCoinducing.locallyConnectedSpace)

/-- A Polish space can be rigid and fail to be locally connected. -/
theorem proved : FrontierMined.PolishFrontierNotLocallyConnectedRigid := by
  obtain ⟨Y, t, _, hp, _, hr, hl⟩ := exists_rigid_compact_contractible_not_locallyConnected
  exact ⟨Y, t, inferInstance, inferInstance, hl, hr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4905
