/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Axioms

/-!
# Generic extensions are models of ZFC

The generic extension `M[G]` of a transitive model `M` of ZFC is a transitive model of ZFC with the
same ordinals. For a countable transitive model it is again a countable transitive model
(`CTM.extend`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For any transitive model `M` of ZFC, forcing poset `poset` in `M`, and `M`-generic filter `G`,
the generic extension `M[G]` is a transitive model of all of ZFC. -/
theorem transitiveModel_genericExtension {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) :
    TransitiveModel (genericExtension M poset.P G) where
  trans := isTransitiveClass_genericExtension TransitiveModel.trans poset.P G
  nonempty := ⟨∅, subset_genericExtension poset hG.one_mem (TransitiveModel.empty_mem M)⟩
  upair_mem := by
    rintro x y ⟨σ₁, hσ₁M, hσ₁N, rfl⟩ ⟨σ₂, hσ₂M, hσ₂N, rfl⟩
    exact ⟨upairName poset.one σ₁ σ₂,
      TransitiveModel.upair_mem (TransitiveModel.pair_mem hσ₁M poset.one_mem)
        (TransitiveModel.pair_mem hσ₂M poset.one_mem),
      isName_upairName poset.one_mem_P hσ₁N hσ₂N, val_upairName hG.one_mem⟩
  sUnion_mem := by
    rintro x ⟨τ, hτM, hτN, rfl⟩
    exact ⟨unionName poset τ, unionName_mem poset hτM, isName_unionName poset hτN,
      val_unionName hG.toIsFilter⟩
  omega_mem := subset_genericExtension poset hG.one_mem TransitiveModel.omega_mem
  powerset := fun _ ha => genericExtension_powerset hG ha
  separation := genericExtension_separation hG
  collection := genericExtension_collection hG
  choice := fun _ ha => genericExtension_choice hG ha

/-- `M` is a transitive submodel of `M[G]`. -/
theorem transitiveSubmodel_genericExtension {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) :
    @TransitiveSubmodel M (genericExtension M poset.P G) _ (transitiveModel_genericExtension hG) :=
  @TransitiveSubmodel.mk M (genericExtension M poset.P G) _ (transitiveModel_genericExtension hG)
    (subset_genericExtension poset hG.one_mem)

/-- `M` and `M[G]` have the exact same ordinals. -/
theorem isOrdinal_mem_genericExtension_iff {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) {α : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) :
    α ∈ genericExtension M poset.P G ↔ α ∈ M := by
  constructor
  · rintro ⟨τ, hτM, _, rfl⟩
    have hle : (val G τ).rank ≤ τ.rank := rank_val_le G τ
    have hrankM : τ.rank.toZFSet ∈ M := rank_toZFSet_mem hτM
    rcases hle.eq_or_lt with heq | hlt
    · rw [← hα.toZFSet_rank_eq, heq]
      exact hrankM
    · rw [← hα.toZFSet_rank_eq]
      exact TransitiveModel.trans hrankM (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
  · exact fun h => subset_genericExtension poset hG.one_mem h

/-- Extend a countable transitive model `M : CTM` by an `M`-generic filter `G` to obtain a new
countable transitive model `M.extend poset hG : CTM`. -/
def CTM.extend (M : CTM.{u}) (poset : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) : CTM.{u} where
  carrier := genericExtension M.carrier poset.P G
  model := transitiveModel_genericExtension hG
  countable := countable_genericExtension M.countable poset.P G

end TopologyByExample.Forcing
