/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChainCondition
public import TopologyByExample.Forcing.Boolean.Embedding.Composition
public import TopologyByExample.Forcing.Boolean.Factorization.Comparison
public import TopologyByExample.Forcing.Boolean.Factorization.Name

/-!
# Ground factorization of every complete embedding

The first embedding of the named iteration and the original embedding agree
as graphs after dense comparison into the positive cone of the larger forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {i : CompleteEmbedding P Q}
  {D : ForcedPosetData M P}

namespace PresentsQuotient

variable (h : i.PresentsQuotient D)

/-- The ground comparison takes every pair to its Boolean event. -/
def embedding : CompleteEmbedding (twoStepPoset M P D) Q.booleanPoset :=
  h.denseMap.embedding

theorem embedding_apply {s : ZFSet.{u}} (hs : s ∈ (twoStepPoset M P D).P) :
    apply h.embedding.fn s = i.factorCode s :=
  h.denseMap.apply_graph hs

theorem embedding_dense : h.embedding.Dense := h.denseMap.embedding_dense

theorem embedding_first :
    h.embedding.comp (twoStepFstEmbedding M P D) = Q.booleanEmbedding.comp i := by
  refine CompleteEmbedding.ext fun p hp ↦ ?_
  rw [comp_apply _ _ hp, comp_apply _ _ hp, twoStepFstEmbedding_apply hp,
    h.embedding_apply (pair_one_mem_twoStepP hp), h.factorCode_first hp,
    Q.booleanEmbedding_apply (i.apply_mem_P hp)]

include h in
theorem hasCCC_iff : HasCCC M.carrier (twoStepPoset M P D) ↔ HasCCC M.carrier Q :=
  h.embedding_dense.hasCCC_iff.symm.trans Q.boolean_hasCCC_iff

end PresentsQuotient

variable (i)

/-- The uniform name obtained from reductions presents the quotient. -/
theorem presents_quotient : i.PresentsQuotient i.quotientName :=
  ⟨fun hG ↦ i.quotientName_eval hG⟩

/-- A single ground comparison for the canonical two-step iteration. -/
def factorEmbedding :
    CompleteEmbedding (twoStepPoset M P i.quotientName) Q.booleanPoset :=
  i.presents_quotient.embedding

theorem factorEmbedding_dense : i.factorEmbedding.Dense := i.presents_quotient.embedding_dense

theorem factorEmbedding_first :
    i.factorEmbedding.comp (twoStepFstEmbedding M P i.quotientName) =
      Q.booleanEmbedding.comp i :=
  i.presents_quotient.embedding_first

theorem factor_hasCCC_iff :
    HasCCC M.carrier (twoStepPoset M P i.quotientName) ↔ HasCCC M.carrier Q :=
  i.presents_quotient.hasCCC_iff

end TopologyByExample.Forcing.CompleteEmbedding
