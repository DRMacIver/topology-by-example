/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.HechlerIteration.Preserve

/-!
# Preservation of an eventually splitting sequence in a mixed iteration

Consider a finite support iteration in which each iterand is a copy of Hechler forcing or a ccc
poset with countable traces. A ground model sequence of length `ω₁` which eventually splits
every infinite set of natural numbers keeps this property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- A stage whose iterand has countable traces keeps an eventually splitting sequence. -/
theorem eventuallySplits_of_countableTraces {B : Book M} {A β : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (htr : CountableTraces (aleph1In M.carrier) (B.rel hβ (B.res G β)))
    (h : EventuallySplits (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  refine (fsFrame M.carrier).eventuallySplits_succ (hb := B.mem) (hbf := B.func) (hβ := hβ)
    (hα := B.index_succ hβ) hA (fsIter_hasCCC M B.mem B.func β (B.index_lt hβ)) hG hK h
    fun _ C hC hN ↦ ?_
  obtain ⟨hQ, hQt⟩ := fsStagePoset_traces M B.mem B.func hβ hgood hK htr
  exact hN.robust_of_traces hC hQ hQt

/-- An eventually splitting sequence of the ground model remains eventually splitting at every
stage of a finite support iteration of copies of Hechler forcing and ccc posets with countable
traces. -/
theorem eventuallySplits_mixed {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        (∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
          (aleph1In M.carrier) e) ∨ CountableTraces (aleph1In M.carrier)
            (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  refine (fsFrame M.carrier).eventuallySplits (hb := hb) (hbf := hbf) (fsIter_hasCCC M hb hbf) hA h0
    (fun β hβ hgood K hK C hC hN ↦ ?_) hα hG
  rcases (hbook β hβ).2 K hK with ⟨e, he, hc⟩ | ht
  · exact hc.robust (subset_genericExtension _ hK.one_mem aleph1In_mem) he nameValue_subset hC hN
  · obtain ⟨hQ, hQt⟩ := fsStagePoset_traces M hb hbf hβ hgood hK ht
    exact hN.robust_of_traces hC hQ hQt

end Hechler

end TopologyByExample.Forcing
