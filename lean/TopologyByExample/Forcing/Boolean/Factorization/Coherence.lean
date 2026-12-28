/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Generic
public import TopologyByExample.Forcing.Boolean.Factorization.Positive
public import TopologyByExample.Forcing.Boolean.Factorization.Split
public import TopologyByExample.Forcing.Boolean.Factorization.Values
public import TopologyByExample.Forcing.Boolean.Quotient.Projection

/-!
# Agreement of the Boolean and two-step descriptions

The coded and algebraic isomorphisms agree. The left adjoint reads the
prefix of a pair, while the generic bijection reads both coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient

open BooleanForcing ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {i : CompleteEmbedding P Q}
  {D : ForcedPosetData M P} (h : i.PresentsQuotient D)
  {H : Set ZFSet.{u}}

/-- The isomorphism on codes agrees with the one on the internal Boolean algebras. -/
theorem onPositive_internal (a : (twoStepPoset M P D).completion) (ha : a.val ≠ ⊥) :
    apply h.onPositive.fn ((twoStepPoset M P D).openCode a.val) =
      Q.openCode (h.internalIso a).val := by
  have hs := (twoStepPoset M P D).mem_positive.mpr ⟨_, a.property, ha, rfl⟩
  have hn : (h.internalIso a).val ≠ ⊥ := by
    rw [h.internalIso_val]
    exact fun he ↦ ha (h.valuesIso.injective (he.trans (map_bot h.valuesIso).symm))
  have ht := Q.mem_positive.mpr ⟨_, (h.internalIso a).property, hn, rfl⟩
  rw [onPositive, descend, comp_apply _ _ hs, onPositive_apply _ hs,
    h.embedding.mapCode_openCode, ← h.valuesIso_unit, ← h.internalIso_val,
    ← Q.booleanEmbedding.mapCode_openCode, mapCode_booleanEmbedding ht]
  exact flatten_basicOpen ht

/-- The left adjoints of the two prefix homomorphisms correspond. -/
theorem retract_valuesIso (a : (twoStepPoset M P D).Values) :
    retract i.values (h.valuesIso a) = retract (twoStepFstEmbedding M P D).values a := by
  apply eq_of_forall_ge_iff
  intro b
  rw [retract_le_iff, retract_le_iff, ← h.valuesIso_first, h.valuesIso.le_iff_le]

theorem retract_internalIso (a : (twoStepPoset M P D).completion) :
    i.internalRetract (h.internalIso a) = (twoStepFstEmbedding M P D).internalRetract a := by
  apply Subtype.ext
  change retract i.values (h.internalIso a).val = _
  rw [h.internalIso_val, h.retract_valuesIso]
  rfl

include h in
theorem retract_factorValue {p σ : ZFSet.{u}} (hs : ZFSet.pair p σ ∈ twoStepP M P D) :
    i.internalRetract (i.factorValue (ZFSet.pair p σ)) = P.atCondition (mem_twoStepP.mp hs).1 := by
  rw [← h.internalIso_atCondition hs, h.retract_internalIso]
  apply Subtype.ext
  change retract (twoStepFstEmbedding M P D).values
    (RO.principal ((twoStepPoset M P D).cond _ hs)) = RO.principal (P.cond p _)
  apply eq_of_forall_ge_iff
  intro a
  rw [retract_le_iff, RO.principal_le_iff, RO.principal_le_iff, TwoStep.mem_values hs]

/-- The comparison in the ground gives exactly the join of the two generics. -/
theorem pairs_combine (hH : IsGeneric Q H) :
    h.pairs H = TwoStep.combine D (i.preimage_isGeneric hH) H := by
  have he := TwoStep.combine_readSecond (i.preimage_isGeneric hH) (h.pairs_isGeneric hH)
    (h.pairs_first hH)
  rw [show TwoStep.readSecond (i.preimage H) (h.pairs H) = H from h.pairs_second hH] at he
  exact he.symm

/-- Recover both coordinates, including their actual genericity witnesses. -/
theorem split_genericEquiv (H : {H : Set ZFSet.{u} // IsGeneric Q H}) :
    TwoStep.split D (h.genericEquiv H) =
      ⟨⟨_, i.preimage_isGeneric H.property⟩, ⟨_, h.generic H.property⟩⟩ := by
  apply (TwoStep.split D).symm.injective
  rw [Equiv.symm_apply_apply]
  exact Subtype.ext (h.pairs_combine H.property)

end TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient
