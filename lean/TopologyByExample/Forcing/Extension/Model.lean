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

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For any transitive model `M` of ZFC, forcing poset `poset` in `M`, and `M`-generic filter `G`,
the generic extension `M[G]` is a transitive model of all of ZFC. -/
theorem transitiveModel_genericExtension {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) :
    TransitiveModel (genericExtension M poset.P G) where
  toTransitiveZF := transitiveZF_genericExtension hG
  holds := fun _ ha => genericExtension_choice hG ha

end

section

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- `M` is a transitive submodel of `M[G]`. -/
theorem transitiveSubmodel_genericExtension {poset : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) :
    @TransitiveSubmodel M (genericExtension M poset.P G) _ (transitiveZF_genericExtension hG) :=
  @TransitiveSubmodel.mk M (genericExtension M poset.P G) _ (transitiveZF_genericExtension hG)
    (subset_genericExtension poset hG.one_mem)

end

/-- `M` and `M[G]` have the exact same ordinals. -/
theorem isOrdinal_mem_genericExtension_iff {M : Set ZFSet.{u}} [TransitiveZF M]
    {poset : ForcingPoset M} {G : Set ZFSet.{u}}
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

/-- Force over a model with arbitrary additional hypotheses. Only ZF is
assumed to persist. Further preservation proofs can use `withHypothesis`. -/
def CTMOf.force {Δ : Set ZFSet.{u} → Prop} (M : CTMOf Δ)
    {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    CTMOf NoExtra where
  carrier := genericExtension M.carrier P.P G
  model := { toTransitiveZF := transitiveZF_genericExtension hG, holds := trivial }
  countable := countable_genericExtension M.countable P.P G

end TopologyByExample.Forcing
