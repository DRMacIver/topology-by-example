/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Embedding
public import TopologyByExample.Forcing.Boolean.Reflector.Universal

/-!
# The ground isomorphism on positive Boolean codes

Descent of the comparison gives inverse ground arrows between the two
positive completions. Restricting the comparison to the prefix recovers
the original map of codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {i : CompleteEmbedding P Q}
  {D : ForcedPosetData M P}

namespace PresentsQuotient

variable (h : i.PresentsQuotient D)

/-- The comparison between the completed presentations as ground posets. -/
def onPositive :
    CompleteEmbedding (twoStepPoset M P D).booleanPoset Q.booleanPoset :=
  h.embedding.descend Q.booleanEmbedding_isIso

theorem onPositive_isIso : h.onPositive.IsIso :=
  Q.booleanEmbedding_isIso.symm.comp h.embedding_dense.onPositive_isIso

theorem onPositive_unit :
    h.onPositive.comp (twoStepPoset M P D).booleanEmbedding = h.embedding :=
  descend_comp_unit h.embedding _

theorem onPositive_basic {s : ZFSet.{u}} (hs : s ∈ (twoStepPoset M P D).P) :
    apply h.onPositive.fn ((twoStepPoset M P D).basicOpen s) = i.factorCode s :=
  (h.embedding.descend_basicOpen _ hs).trans (h.embedding_apply hs)

theorem onPositive_first :
    h.onPositive.comp (twoStepFstEmbedding M P D).onPositive = i.onPositive := by
  apply restrict_injective Q.booleanEmbedding_isIso
  rw [comp_assoc, naturality, ← comp_assoc, h.onPositive_unit, h.embedding_first, naturality]

theorem onPositive_unique {j :
    CompleteEmbedding (twoStepPoset M P D).booleanPoset Q.booleanPoset}
    (hj : j.comp (twoStepPoset M P D).booleanEmbedding = h.embedding) :
    j = h.onPositive :=
  descend_unique _ hj

end PresentsQuotient

variable (i)

/-- The canonical isomorphism of ground positive completions. -/
def factorOnPositive :
    CompleteEmbedding (twoStepPoset M P i.quotientName).booleanPoset Q.booleanPoset :=
  i.presents_quotient.onPositive

theorem factorOnPositive_isIso : i.factorOnPositive.IsIso :=
  i.presents_quotient.onPositive_isIso

theorem factorOnPositive_first :
    i.factorOnPositive.comp (twoStepFstEmbedding M P i.quotientName).onPositive =
      i.onPositive :=
  i.presents_quotient.onPositive_first

end TopologyByExample.Forcing.CompleteEmbedding
