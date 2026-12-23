/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Dense
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Transport of models through dense embeddings

Any predicate on countable transitive models can be transported across a dense
embedding, with the same ground and the same final universe. The proof uses
minimality of generic extensions and does not require the predicate to have
been presented as a formula.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace CompleteEmbedding

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}
  {G H : Set ZFSet.{u}} (i : CompleteEmbedding P Q)

/-- The forward image filter is definable using the original filter and the embedding. -/
theorem genericSet_push_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hsub : M ⊆ N)
    (hG : G ⊆ P.P) (hN : genericSet P G ∈ N) : genericSet Q (i.push G) ∈ N := by
  let F (t : ZFSet.{u}) := ∃ p ∈ genericSet P G, ∃ q ∈ Q.P,
    ZFSet.pair p q ∈ i.fn ∧ Q.Le q t
  have hF : Definable1 N F :=
    (Delta0Pred.bex_const TransitiveModel.trans hN
      (Delta0Pred.bex_const TransitiveModel.trans (hsub Q.P_mem)
        ((Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
          (hsub i.fn_mem) 1 0).and
        (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
          (hsub Q.le_mem) 0 2)))).toDefinable
  have hd : Definable1 N (· ∈ i.push G) := by
    refine DefinablePred.of_iff hF fun ρ _ => ?_
    constructor
    · rintro ⟨p, hp, q, _, hpq, hqt⟩
      exact ⟨p, (mem_genericSet hG).mp hp, by
        rwa [apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpq]⟩
    · rintro ⟨p, hp, hpt⟩
      exact ⟨p, (mem_genericSet hG).mpr hp, _, i.apply_mem_P (hG hp), i.graph_pair (hG hp), hpt⟩
  exact sep_mem_of_definable hd (hsub Q.P_mem)

namespace Dense

variable {i} (hi : i.Dense)
include hi

theorem extension_push (hG : IsGeneric P G) :
    genericExtension M Q.P (i.push G) = genericExtension M P.P G := by
  let := transitiveModel_genericExtension hG
  have hsub := subset_genericExtension P hG.one_mem
  refine Set.Subset.antisymm
    (genericExtension_subset_of_mem Q (hi.push_isGeneric hG).subset hsub
      (i.genericSet_push_mem hsub hG.subset
        (genericSet_mem_genericExtension P hG.toIsFilter))) ?_
  simpa only [hi.preimage_push hG] using i.genericExtension_subset (i.push G)

theorem extension_preimage (hH : IsGeneric Q H) :
    genericExtension M P.P (i.preimage H) = genericExtension M Q.P H := by
  simpa only [hi.push_preimage hH] using (hi.extension_push (i.preimage_isGeneric hH)).symm

end Dense

end CompleteEmbedding

/-- Countable transitive models are determined by their carriers. -/
theorem CTM.eq_of_carrier_eq {M N : CTM.{u}} (h : M.carrier = N.carrier) : M = N := by
  cases M
  cases N
  congr

namespace CompleteEmbedding.Dense

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {i : CompleteEmbedding P Q}
  (hi : i.Dense) {G H : Set ZFSet.{u}}

include hi

theorem extend_push (hG : IsGeneric P G) :
    M.extend Q (hi.push_isGeneric hG) = M.extend P hG :=
  CTM.eq_of_carrier_eq (hi.extension_push hG)

theorem extend_preimage (hH : IsGeneric Q H) :
    M.extend P (i.preimage_isGeneric hH) = M.extend Q hH :=
  CTM.eq_of_carrier_eq (hi.extension_preimage hH)

/-- A single theorem transports a joint assertion about the whole extension. -/
theorem forall_generic_iff (φ : CTM.{u} → Prop) :
    (∀ G (hG : IsGeneric P G), φ (M.extend P hG)) ↔
    ∀ H (hH : IsGeneric Q H), φ (M.extend Q hH) := by
  constructor
  · intro h H hH
    rw [← hi.extend_preimage hH]
    exact h _ _
  · intro h G hG
    rw [← hi.extend_push hG]
    exact h _ _

/-- Existential realisation also transfers with the identical final model. -/
theorem exists_generic_iff (φ : CTM.{u} → Prop) :
    (∃ G, ∃ hG : IsGeneric P G, φ (M.extend P hG)) ↔
    ∃ H, ∃ hH : IsGeneric Q H, φ (M.extend Q hH) := by
  constructor
  · rintro ⟨G, hG, h⟩
    exact ⟨_, hi.push_isGeneric hG, by rwa [hi.extend_push hG]⟩
  · rintro ⟨H, hH, h⟩
    exact ⟨_, i.preimage_isGeneric hH, by rwa [hi.extend_preimage hH]⟩

end CompleteEmbedding.Dense

end TopologyByExample.Forcing
