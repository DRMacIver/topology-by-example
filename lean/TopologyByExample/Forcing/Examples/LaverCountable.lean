/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.CountableCover
public import TopologyByExample.Forcing.Examples.LaverModel

/-!
# Countable covering at intermediate stages of the Laver iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- At any intermediate stage the extension's countable subsets of a ground
set are covered by countable sets from the ground model. -/
theorem laverIter_countable_cover (M : CTM.{u}) {ξ A C : ZFSet.{u}}
    (hξ : ξ ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hξ)) G)
    (hA : A ∈ M.carrier)
    (hC : C ∈ (M.extend _ hG).carrier) (hCA : C ⊆ A)
    (hc : IsCountableIn (M.extend _ hG).carrier C) :
    ∃ B ∈ M.carrier, IsCountableIn M.carrier B ∧ C ⊆ B :=
  proper_countable_cover M _ (csIter_isProper_of_shelahIH (laverIterSpec M) _
    (csIter_shelah_extension _ (laverIterSpec_allProper M) _)) hG hA hC hCA hc

end TopologyByExample.Forcing
