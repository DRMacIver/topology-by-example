/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Step
public import TopologyByExample.Forcing.HechlerSouslin.Preserve

/-!
# Eventually splitting sequences in the mixed iteration

An eventually splitting sequence of the ground model survives a finite support iteration whose
iterands are copies of Hechler forcing, copies of posets which avoid an ideal, and ccc posets with
countable traces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Tower

namespace Avoid

/-- A poset which avoids an ideal is robust for each narrow sequence. -/
theorem IsCopy.robust {N : Set ZFSet.{u}} [TransitiveModel N] {A X S O R e : ZFSet.{u}}
    (hc : IsCopy (small N X S) R O e) (hX : X ∈ N) (hS : S ∈ N) (hO : O ∈ N) (he : e ∈ N)
    (hR : R ⊆ ZFSet.prod O O) (hA : A ∈ N) (h : Narrow N A (aleph1In N)) :
    Robust N A (aleph1In N) R :=
  h.robust_of_test hA fun _ hn _ hnm hpm hnp _ hex ↦
    exists_test_sets hc hX hS hO he hn hnm hpm hnp hR hex

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- An eventually splitting sequence of the ground model remains eventually splitting at every
stage of a finite support iteration of copies of Hechler forcing, posets which avoid an ideal, and
ccc posets with countable traces. -/
theorem eventuallySplits_mixed {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        CountableTraces (aleph1In M.carrier)
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)) ∨
        (∃ e ∈ (M.extend _ hK).carrier, Hechler.IsCopy (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
          (aleph1In M.carrier) e) ∨
        ∃ X ∈ (M.extend _ hK).carrier, ∃ S ∈ (M.extend _ hK).carrier,
          ∃ e ∈ (M.extend _ hK).carrier, IsCopy (small (M.extend _ hK).carrier X S)
            (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
            (aleph1In M.carrier) e)
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  refine (fsFrame M.carrier).eventuallySplits (hb := hb) (hbf := hbf) (fsIter_hasCCC M hb hbf) hA h0
    (fun β hβ hgood K hK C hC hN ↦ ?_) hα hG
  have hO := subset_genericExtension (FSBook.before M hb hbf hβ) hK.one_mem
    (aleph1In_mem (M := M.carrier))
  rcases (hbook β hβ).2 K hK with ht | ⟨e, he, hc⟩ | ⟨X, hX, S, hS, e, he, hc⟩
  · obtain ⟨hQ, hQt⟩ := fsStagePoset_traces M hb hbf hβ hgood hK ht
    exact hN.robust_of_traces hC hQ hQt
  · exact hc.robust hO he nameValue_subset hC hN
  · exact hc.robust hX hS hO he nameValue_subset hC hN

end Avoid

end TopologyByExample.Forcing
