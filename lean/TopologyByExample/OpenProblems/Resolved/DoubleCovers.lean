/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Tactic

/-!
# Quotients by an involution without fixed points

The quotient map of a compact metric space by a continuous involution without fixed points is a
local homeomorphism onto a compact metric space. The quotient is realised as the space of all
orbits in the hyperspace.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.DoubleCovers

open HoustonAndNadlerContinua

/-- A continuous involution without fixed points is the exchange of sheets of a double cover. -/
public theorem exists_quotient {X : Type} [MetricSpace X] [CompactSpace X] {σ : X → X}
    (hσ : Continuous σ) (h2 : ∀ x, σ (σ x) = x) (hne : ∀ x, σ x ≠ x) :
    ∃ (Y : Type) (_ : MetricSpace Y) (f : X → Y), CompactSpace Y ∧ Surjective f ∧ IsLocalHomeo f ∧
      ∀ x y, f x = f y ↔ x = y ∨ x = σ y := by
  let q (x : X) : NonemptyCompacts X := {x} ⊔ {σ x}
  have hq : Continuous q := NonemptyCompacts.continuous_singleton.sup
    (NonemptyCompacts.continuous_singleton.comp hσ)
  have hmem {x y : X} : y ∈ q x ↔ y = x ∨ y = σ x := .rfl
  have hqq (x y : X) : q x = q y ↔ x = y ∨ x = σ y := by
    constructor
    · intro h
      exact hmem.1 (h ▸ hmem.2 (Or.inl rfl))
    · rintro (rfl | rfl)
      · rfl
      · change {σ y} ⊔ {σ (σ y)} = {y} ⊔ {σ y}
        rw [h2, sup_comm]
  let f : X → range q := rangeFactorization q
  have hf : Continuous f := hq.subtype_mk _
  have hs : Surjective f := rangeFactorization_surjective
  have hff (x y : X) : f x = f y ↔ x = y ∨ x = σ y := Subtype.ext_iff.trans (hqq x y)
  have : CompactSpace (range q) := isCompact_iff_compactSpace.1 (isCompact_range hq)
  have ho : IsOpenMap f := fun V hV ↦ by
    rw [← (hf.isClosedMap.isQuotientMap hf hs).isOpen_preimage]
    have h3 : f ⁻¹' (f '' V) = V ∪ σ ⁻¹' V := by
      ext x
      constructor
      · rintro ⟨y, hy, hxy⟩
        rcases (hff y x).1 hxy with rfl | rfl
        · exact Or.inl hy
        · exact Or.inr hy
      · rintro (hx | hx)
        · exact ⟨x, hx, rfl⟩
        · exact ⟨σ x, hx, (hff _ _).2 (Or.inr rfl)⟩
    rw [h3]
    exact hV.union (hV.preimage hσ)
  refine ⟨range q, inferInstance, f, this, hs, ⟨hf, fun x ↦ ?_⟩, hff⟩
  obtain ⟨V, W, hV, hW, hxV, hxW, hVW⟩ := t2_separation (hne x).symm
  have hU : IsOpen (V ∩ σ ⁻¹' W) := hV.inter (hW.preimage hσ)
  refine ⟨V ∩ σ ⁻¹' W, hU, ⟨hxV, hxW⟩, ho _ hU, ?_⟩
  have h3 : IsOpenEmbedding ((V ∩ σ ⁻¹' W).domRestrict f) := by
    refine .of_continuous_injective_isOpenMap (hf.comp continuous_subtypeVal) (fun y z h ↦ ?_)
      (ho.comp hU.isOpenMap_subtypeVal)
    rcases (hff _ _).1 h with h | h
    · exact Subtype.ext h
    · exact (hVW.le_bot ⟨y.property.1, h ▸ z.property.2⟩).elim
  exact ⟨h3.isEmbedding.toHomeomorph.trans (.setCongr (range_domRestrict _ _)), fun _ ↦ rfl⟩

end TopologyByExample.OpenProblems.Resolved.DoubleCovers
