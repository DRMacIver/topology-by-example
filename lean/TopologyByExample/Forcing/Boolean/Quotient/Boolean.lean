/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Associativity
public import TopologyByExample.Forcing.Boolean.Embedding.Naturality

/-!
# The quotient after passage to Boolean presentations

Replacing the first forcing by a dense presentation preserves the
quotient and its ground. Replacing the large forcing by a dense
presentation gives a dense embedding of quotients. Naturality of the
Boolean completion identifies the result with the quotient of the
induced map on the internal positive cones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier}
  {G H : Set ZFSet.{u}} {e : CompleteEmbedding P Q}

namespace Dense

variable (he : e.Dense) (j : CompleteEmbedding Q R) (hG : IsGeneric P G)

theorem quotient_generic :
    IsGeneric ((j.comp e).quotient hG) H ↔ IsGeneric (j.quotient (he.push_isGeneric hG)) H := by
  rw [(j.comp e).quotient_generic_iff, j.quotient_generic_iff, preimage_comp]
  refine and_congr_right fun h ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
  · rw [← hx, he.push_preimage (j.preimage_isGeneric h)]
  · rw [hx, he.preimage_push hG]

/-- Densely changing the first forcing preserves the quotient literally. -/
theorem quotient_eq :
    (⟨M.extend P hG, (j.comp e).quotient hG⟩ : Σ W : CTM.{u}, ForcingPoset W.carrier) =
    ⟨M.extend Q (he.push_isGeneric hG), j.quotient (he.push_isGeneric hG)⟩ := by
  have hc : ((j.comp e).quotient hG).P = (j.quotient (he.push_isGeneric hG)).P :=
    ForcingPoset.conditions_eq_of_generics fun _ ↦ he.quotient_generic j hG
  refine ForcingPoset.pack_eq (he.extend_push hG).symm hc ?_ rfl
  exact congrArg (fun X ↦ ZFSet.prod X X ∩ R.le) hc

end Dense

variable (i : CompleteEmbedding P Q) (hG : IsGeneric P G)

/-- In the intermediate extension, the surviving positive elements of the
old Boolean completion, ordered by the original order. -/
def booleanQuotient : ForcingPoset (M.extend P hG).carrier :=
  (Q.booleanEmbedding.comp i).quotient hG

/-- The original quotient embeds densely into the Boolean presentation. -/
def toBooleanQuotient : CompleteEmbedding (i.quotient hG) (i.booleanQuotient hG) :=
  Q.booleanEmbedding.quotientEmbedding i hG

theorem toBooleanQuotient_dense : (i.toBooleanQuotient hG).Dense :=
  Q.booleanEmbedding_dense.quotientEmbedding i hG

theorem toBooleanQuotient_apply {q : ZFSet.{u}} (hq : q ∈ (i.quotient hG).P) :
    apply (i.toBooleanQuotient hG).fn q = Q.basicOpen q := by
  rw [toBooleanQuotient, quotientEmbedding_apply _ _ _ hq,
    ForcingPoset.booleanEmbedding_apply ((i.mem_quotient hG).mp hq).1]

theorem booleanQuotient_eq :
    (⟨M.extend P hG, i.booleanQuotient hG⟩ : Σ W : CTM.{u}, ForcingPoset W.carrier) =
    ⟨M.extend P.booleanPoset (P.booleanEmbedding_dense.push_isGeneric hG),
      i.onPositive.quotient (P.booleanEmbedding_dense.push_isGeneric hG)⟩ := by
  rw [booleanQuotient, ← i.naturality]
  exact P.booleanEmbedding_dense.quotient_eq i.onPositive hG

theorem booleanQuotient_generic :
    IsGeneric (i.booleanQuotient hG) H ↔
      IsGeneric (i.onPositive.quotient (P.booleanEmbedding_dense.push_isGeneric hG)) H := by
  rw [booleanQuotient, ← i.naturality]
  exact P.booleanEmbedding_dense.quotient_generic i.onPositive hG

end TopologyByExample.Forcing.CompleteEmbedding
