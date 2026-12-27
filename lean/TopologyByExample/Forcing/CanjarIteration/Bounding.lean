/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Book
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Unbounded

/-!
# Preservation of an unbounded family

An increasing unbounded family of length `ω₁` in the ground model remains unbounded in every
finite support iteration of the stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- An increasing unbounded family of the ground model remains unbounded at every stage of an
iteration whose iterands are stages as long as the family is unbounded. -/
theorem unbounded_iteration {B Q : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) B)
    (h0 : Unbounded M.carrier (aleph1In M.carrier) B)
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
      Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B →
        Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega Q B
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) B := by
  exact (fsFrame M.carrier).unbounded (hb := hb) (hbf := hbf) (fsIter_hasCCC M hb hbf) hB
    aleph1In_mem isOrdinal_aleph1In (fun _ ↦ succ_mem_aleph1) hinc h0
    (fun β hβ _ K hK h ↦ (hbook β hβ K hK h).keep) hα hG <| by
      rw [← ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α hα) hG]
      exact fun K hK hc hs ↦ exists_bound_of_isCountableIn_aleph1 hK hs hc

end TopologyByExample.Forcing.CanjarIteration
