/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Trace
public import TopologyByExample.Forcing.ThinSets.Step
public import TopologyByExample.Forcing.CompactPoints.Third
import TopologyByExample.Forcing.Iteration.SequenceIterands
import TopologyByExample.Forcing.PartitionForcing.SmallSets
import TopologyByExample.Forcing.MarkedTree.Ideal
import TopologyByExample.Forcing.NoNewReals.StepIndex
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Forcing.ThinSets.Generic

/-!
# The thin set principle over a marked tree

At a limit where a relation is guessed, the ideal of countable thin
sets gives a protecting order fulfilling the request. The chosen order
does the same. Uncountability and thinness pass to the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open ProperIteration StageReflect NamedOrder FarRelationRows CompactPoints ThinSets

namespace Ideal

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (B : FarRelationRows.Book M)

private theorem stage_makes (hS : Bounds S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier) (hG : IsGeneric (full S) G)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hβ' : insert β β ∈ aleph2In M.carrier)
    (hE : SameStage S (choice B).orders.spec β)
    (Q : ForcingPoset (stage hG hβ).carrier)
    (hQs : Q.P ⊆ PartitionForcing.Small (stage hG hβ).carrier)
    (hQp : Protected (stage hG hβ).carrier Q)
    (hQ : ∀ H (hH : IsGeneric Q H), CodedF Witness ((stage hG hβ).extend Q hH).carrier
      (request B β _ (generic_upTo hG hβ))) :
    CodedF Witness (stage hG hβ').carrier (request B β _ (generic_upTo hG hβ)) := by
  have hE' : ChosenAt S β (choice B) := by
    intro hβ K hK
    rw [(choice B).orders.eval_of_sameStage hE hβ hK]
    exact ⟨_, IsCopy.refl _⟩
  have hcc := csIter_stage_hasAleph2CC S hS.cc (ZFSet.mem_insert_of_mem _ hβ)
  have hsm : (poset (S := S) hβ).P ⊆ PartitionForcing.Small M.carrier :=
    fun _ hp ↦ hSm ((poset_iff (S := S) hβ).mp hp).1
  have h1 := hS.stage hβ (generic_upTo hG hβ)
  have hpw := (cardinal_upper_bounds_of_preserves M _ hGCH hcc
    (small_size hGCH _ hsm) (generic_upTo hG hβ) h1).1
  have h2 := aleph2CC_preserves_alephNat M _ hcc (generic_upTo hG hβ) h1 2
  obtain ⟨H, hH, he⟩ := hE'.exists_extend hG hβ hβ'
  rw [he]
  exact makes B (trans aleph2In_mem hβ) _ rfl (generic_upTo hG hβ)
    hcc hsm hpw h1 h2 Q hQs hQp hQ hH

/-- Thin sets exist in the final extension when all limits make the indicated choice. -/
theorem thin (hS : Bounds S) (hGCH : GCHIn M.carrier)
    (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier) (hG : IsGeneric (full S) G)
    (hE : ∀ β ∈ limits M, SameStage S (choice B).orders.spec β) :
    ThinSetPrincipleIn (finalModel hG).carrier := by
  obtain ⟨X, hX, hs, e, he, hi⟩ := exists_index M.carrier
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier := hS.preserves hG
  have hXW := ground_subset hG hX
  have hsW := hs.trans (PartitionForcing.realsIn_mono (ground_subset hG))
  have hiW : HasBijectionIn (finalModel hG).carrier (aleph1In (finalModel hG).carrier) X :=
    ⟨e, ground_subset hG he, by rw [h1]; exact hi⟩
  refine ⟨X, hXW, hsW, hiW, fun R hR hr h ↦ ?_⟩
  obtain ⟨T, hT, ht, h⟩ := h.exists_guess hXW hR hr
  obtain ⟨β, hβ, hlim, C, hC, heq, htrace⟩ := exists_trace B hS hGCH hSm hG hT ht
  have hN := ground_stage hG hβ
  have h1N := h1.trans (hS.stage hβ (generic_upTo hG hβ)).symm
  have hXN := hN hX
  have hsN := hs.trans (PartitionForcing.realsIn_mono hN)
  have hiN : HasBijectionIn (stage hG hβ).carrier (aleph1In (stage hG hβ).carrier) X :=
    ⟨e, hN he, by rw [← h1N, h1]; exact hi⟩
  obtain ⟨hrN, ha⟩ := h _ (stage_subset hG hβ) h1N hXN hsN hiN C hC htrace
  have hRN : R ∈ (stage hG hβ).carrier := hrN ▸ relOf_mem hC
  have hβ' := insert_self_mem_aleph2In hβ
  have h1' := h1.trans (hS.stage hβ' (generic_upTo hG hβ')).symm
  have hstep := stage_mono hG hβ hβ' fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  refine HasThinSet.mono ?_ (stage_subset hG hβ') h1' (hstep hXN)
  apply (codedWitness_iff hstep hC hXN hsN hrN hr ha.self).mp
  have hrequest : request B β _ (generic_upTo hG hβ) =
      ZFSet.pair (ZFSet.pair (aleph1In (stage hG hβ).carrier)
        (realsIn (stage hG hβ).carrier)) C := by
    unfold request
    rw [NoNewReals.sUnion_limit hlim, heq]
  let I := isPIdeal hXN hRN ha.upper
  have hhc : X ⊆ heredCardLtIn (stage hG hβ).carrier (aleph1In (stage hG hβ).carrier) :=
    fun _ hx ↦ PartitionForcing.real_mem_heredCardLtIn (hsN hx)
  rw [← hrequest]
  refine stage_makes B hS hGCH hSm hG hβ hβ' (hE _ ((offsets_limit hβ hlim 0).mpr rfl))
    I.poset (I.small (hS.ch hβ (generic_upTo hG hβ)) hsN) (protects I hhc) fun H hH ↦ ?_
  rw [hrequest]
  have hNW : (stage hG hβ).carrier ⊆ ((stage hG hβ).extend _ hH).carrier :=
    subset_genericExtension I.poset hH.one_mem
  apply (codedWitness_iff hNW hC hXN hsN hrN hr ha.self).mpr
  obtain ⟨f, hf, hfi, -⟩ := hiN
  have hu : ¬ IsCountableIn (stage hG hβ).carrier X := fun hc ↦ not_isCountableIn_aleph1In
    (hasInjectionIn_trans aleph1In_mem hXN omega_mem ⟨f, hf, hfi⟩ hc)
  obtain ⟨b, hb, hbs, hc, h⟩ := I.exists_uncountable hhc hu (ha.orthogonal hXN) hH
  exact hasThinSet_of_orthogonal hNW hXN hRN hb hbs hc fun _ hA _ ↦ h _ hA

end Ideal

end TopologyByExample.Forcing.MarkedTree
