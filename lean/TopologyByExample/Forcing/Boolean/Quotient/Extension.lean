/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Generic
public import TopologyByExample.Forcing.Boolean.History
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# A witnessed edge from an intermediate model to the full extension

The two descriptions of the last filter give the same set. Minimality
of generic extensions then identifies the two final models. We retain
the actual quotient forcing and filter as a step whose endpoints are
the intermediate and full extensions, respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G H : Set ZFSet.{u}}

theorem genericSet_quotient (hG : IsGeneric P G) (h : IsGeneric (i.quotient hG) H) :
    genericSet (i.quotient hG) H = genericSet Q H := by
  ext x
  rw [mem_genericSet h.subset, mem_genericSet (i.generic_of_quotient hG h).subset]

/-- Iterating by the quotient produces the very same countable transitive model. -/
theorem extend_quotient (hH : IsGeneric Q H) :
    (M.extend P (i.preimage_isGeneric hH)).extend _ (i.quotient_isGeneric hH) = M.extend Q hH := by
  have hG := i.preimage_isGeneric hH
  have h := i.quotient_isGeneric hH
  have he := i.genericSet_quotient hG h
  have hs : (M.extend P hG).carrier ⊆ (M.extend Q hH).carrier := i.genericExtension_subset H
  have hm : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have ht : M.carrier ⊆ ((M.extend P hG).extend _ h).carrier :=
    hm.trans (subset_genericExtension (i.quotient hG) h.one_mem)
  apply CTM.eq_of_carrier_eq
  refine Set.Subset.antisymm
    (genericExtension_subset_of_mem (i.quotient hG) h.subset hs ?_)
    (genericExtension_subset_of_mem Q hH.subset ht ?_)
  · rw [he]
    exact genericSet_mem_genericExtension Q hH.toIsFilter
  · rw [← he]
    exact genericSet_mem_genericExtension (i.quotient hG) h.toIsFilter

theorem extend_generic_of_quotient (hG : IsGeneric P G) (h : IsGeneric (i.quotient hG) H) :
    (M.extend P hG).extend _ h = M.extend Q (i.generic_of_quotient hG h) := by
  have he := i.preimage_of_quotient hG h
  subst G
  exact i.extend_quotient (i.generic_of_quotient _ h)

/-- The edge determined by an embedding and a generic on its target. -/
def quotientStep (hH : IsGeneric Q H) :
    CTM.Step (M.extend P (i.preimage_isGeneric hH)) (M.extend Q hH) where
  poset := i.quotient (i.preimage_isGeneric hH)
  filter := H
  generic := i.quotient_isGeneric hH
  endpoint := i.extend_quotient hH

/-- The same edge when the generic on the source is named separately. -/
def quotientStepOfEq (hG : IsGeneric P G) (hH : IsGeneric Q H) (he : i.preimage H = G) :
    CTM.Step (M.extend P hG) (M.extend Q hH) where
  poset := i.quotient hG
  filter := H
  generic := (i.quotient_generic_iff hG).mpr ⟨hH, he⟩
  endpoint := i.extend_generic_of_quotient hG ((i.quotient_generic_iff hG).mpr ⟨hH, he⟩)

/-- The full forcing through the intermediate model. -/
def factorHistory (hH : IsGeneric Q H) : CTM.History M (M.extend Q hH) :=
  .cons (.ofGeneric M P (i.preimage_isGeneric hH)) (.cons (i.quotientStep hH) (.nil _))

@[simp]
theorem length_factorHistory (hH : IsGeneric Q H) : (i.factorHistory hH).length = 2 := rfl

end TopologyByExample.Forcing.CompleteEmbedding
