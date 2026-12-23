/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.HechlerIteration.Preserve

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
  intro x hx ho
  let N := (M.extend _ hK).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func β (B.index_lt hβ)) hK
  obtain ⟨E, hE, δ, hδ, hc⟩ := Book.exists_trace_cover hβ hgood hG hK htr hw isCountableIn_omega hx
  have h' : EventuallySplits N A (aleph1In N) := h1.symm ▸ h
  obtain ⟨ξ, hξ, hs⟩ := h'.sections (hMN hA) (trans (M := N) (hMN aleph1In_mem) hδ)
    (isCountableIn_of_mem_aleph1In (h1.symm ▸ hδ)) hE
  rw [h1] at hξ hs
  refine ⟨ξ, hξ, fun η hη hlt ↦ cuts_of_sides M hA (trans aleph1In_mem hη) fun C hC hCs m hm ↦ ?_⟩
  by_contra hno
  let D := ZFSet.sep (fun j ↦ m ∈ j ∧ j ∈ C) ZFSet.omega
  have hD : D ∈ N := hMN (sep_mem_of_definable ((((PureDelta0.mem 1 0).and
    (PureDelta0.mem 0 2)).toDefinable1 (M := M.carrier) [m, C] (by
      simp [trans omega_mem hm, hC])).of_iff fun _ _ ↦ Iff.rfl) hw)
  obtain ⟨ζ, hζ, hxE, hDE⟩ := hc D hD fun j hj ↦ by
    obtain ⟨hj, hmj, hjC⟩ := ZFSet.mem_sep.mp hj
    exact ⟨hj, fun hjx ↦ hno ⟨j, hj, hmj, hjC, hjx⟩⟩
  obtain ⟨j, hj, hmj, hjC, hjE⟩ := (hs η hη hlt ζ hζ (ho.mono hxE)).side hCs m hm
  exact hDE j (ZFSet.mem_sep.mpr ⟨hj, hmj, hjC⟩) hjE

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
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine limit M hb hbf hA h0 hα (fun β hβα hδ K hK ↦ ?_) hG
    have hβ := FSCond.stage_sub hα hβα
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    have hL := fsIter_generic_restrict hb hbf hδ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    rcases (hbook β hβ).2 _ hL with ⟨e, he, hc⟩ | ht
    · exact step M hb hbf hA hβ hδ (hbook β hβ).1 hK hL he hc (ih β hβα hβ' _ hL)
    · exact eventuallySplits_of_countableTraces M (B := ⟨book, hb, hbf⟩) hA hβ (hbook β hβ).1 hK hL
        ht (ih β hβα hβ' _ hL)

end Hechler

end TopologyByExample.Forcing
