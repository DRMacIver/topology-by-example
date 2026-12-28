/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Coherence

/-!
# Uniform two-step factorization over a fixed ground

Every complete embedding of ground forcing posets factors through a single
named iteration. The original prefix maps are recovered on the nose. The
more general results in `PresentsQuotient` also apply when changing the
name or its full pool without changing the evaluated quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)

/-- A name for the quotient, a dense ground comparison and an actual isomorphism
of positive completions, with both prefix squares commuting as graphs. -/
theorem factorization :
    ∃ D : ForcedPosetData M P,
      (∀ {G : Set ZFSet.{u}} (hG : IsGeneric P G), D.eval hG = i.quotient hG) ∧
      ∃ d : CompleteEmbedding (twoStepPoset M P D) Q.booleanPoset,
        d.Dense ∧ d.comp (twoStepFstEmbedding M P D) = Q.booleanEmbedding.comp i ∧
        ∃ j : CompleteEmbedding (twoStepPoset M P D).booleanPoset Q.booleanPoset,
          j.IsIso ∧ j.comp (twoStepPoset M P D).booleanEmbedding = d ∧
            j.comp (twoStepFstEmbedding M P D).onPositive = i.onPositive :=
  ⟨i.quotientName, fun hG ↦ i.quotientName_eval hG, i.factorEmbedding, i.factorEmbedding_dense,
    i.factorEmbedding_first, i.factorOnPositive, i.factorOnPositive_isIso,
    i.presents_quotient.onPositive_unit, i.factorOnPositive_first⟩

/-- The canonical external Boolean isomorphism. -/
def factorIso : (twoStepPoset M P i.quotientName).Values ≃o Q.Values :=
  i.presents_quotient.valuesIso

theorem factorIso_first (a : P.Values) :
    i.factorIso ((twoStepFstEmbedding M P i.quotientName).values a) = i.values a :=
  i.presents_quotient.valuesIso_first a

theorem factorIso_pair {p σ : ZFSet.{u}} (hs : ZFSet.pair p σ ∈ twoStepP M P i.quotientName) :
    i.factorIso (RO.principal ((twoStepPoset M P i.quotientName).cond _ hs)) =
      (i.factorValue (ZFSet.pair p σ)).val :=
  i.presents_quotient.valuesIso_principal hs

/-- The canonical internal Boolean isomorphism. -/
def factorInternalIso : (twoStepPoset M P i.quotientName).completion ≃o Q.completion :=
  i.presents_quotient.internalIso

theorem factorInternalIso_first (a : P.completion) :
    i.factorInternalIso ((twoStepFstEmbedding M P i.quotientName).internalHom a) =
      i.internalHom a :=
  i.presents_quotient.internalIso_first a

/-- The canonical isomorphism on the resized complete algebras. -/
def factorSmallIso : (twoStepPoset M P i.quotientName).SmallValues ≃o Q.SmallValues :=
  i.presents_quotient.smallValuesIso

theorem factorSmallIso_first (a : P.SmallValues) :
    i.factorSmallIso ((twoStepFstEmbedding M P i.quotientName).smallValues a) =
      i.smallValues a :=
  i.presents_quotient.smallValuesIso_first a

/-- Recover a `Q`-generic from the iteration generic and conversely. -/
def factorGenerics :
    {H : Set ZFSet.{u} // IsGeneric Q H} ≃
      {K : Set ZFSet.{u} // IsGeneric (twoStepPoset M P i.quotientName) K} :=
  i.presents_quotient.genericEquiv

theorem factorGenerics_split (H : {H : Set ZFSet.{u} // IsGeneric Q H}) :
    TwoStep.split i.quotientName (i.factorGenerics H) =
      ⟨⟨i.preimage H.val, i.preimage_isGeneric H.property⟩,
        ⟨H.val, i.presents_quotient.generic H.property⟩⟩ :=
  i.presents_quotient.split_genericEquiv H

theorem factorGenerics_extend (H : {H : Set ZFSet.{u} // IsGeneric Q H}) :
    M.extend _ (i.factorGenerics H).property = M.extend Q H.property :=
  i.presents_quotient.genericEquiv_extend H

end TopologyByExample.Forcing.CompleteEmbedding
