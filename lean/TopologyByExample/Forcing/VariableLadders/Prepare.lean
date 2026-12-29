/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Safe

/-!
# Covering the history before continuing a strip

Fill any missing positions of the history with high values.
A bounded filling then handles the other arguments in the
interval without affecting the earlier strips.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a b p K β θ : ZFSet.{u}} {h : Run M D B}

theorem Fills.prepare (hh : h.Fills K) (hK : Model M.carrier θ K)
    (he : Model.height M.carrier K ∈ D.E) (hb : b ∈ stages M.carrier)
    (ha : a ∈ b) (haK : a ∈ K) (hβ : β ∈ Model.height M.carrier K)
    (hp : p ∈ h.order.P) (hpK : p ∈ K) (hpb : p ⊆ entries M.carrier b) (hl : Below p β) :
    ∃ v ∈ K, v ∈ h.order.P ∧ v ⊆ entries M.carrier b ∧ p ⊆ v ∧
      part M.carrier v a ⊆ part M.carrier p a ∧ Filled v a β ∧
      D.Protected (Model.height M.carrier K) {a} p v := by
  have hβ' := (ZFSet.mem_inter.mp hβ).2
  have ha' := stage_sub hb ha
  have hJ : ({a} : ZFSet.{u}) ⊆ K := fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ haK
  obtain ⟨s, hs, hs', hf, ht⟩ := h.valid.paint he hβ (h.legal.mp hp).fn
    (J := {a}) (by simp)
  have hsK := marks_in_model hK hJ hpK
    ((isOrdinal_aleph1In.mem hK.height_mem).subset_of_mem hβ) hs hs'
  have hu : Near a β p (p ∪ s) :=
    fun _ hx ↦ (ZFSet.mem_union.mp hx).imp_right (hs' ·)
  have hl' := hu.on_stage hpb ha hβ'
  have hm := h.valid.finite (B := B) (trans stages_mem hb) hs
    (fun _ hx ↦ hl' (right_union _ _ hx)) (sub_function hf (right_union _ _))
  have hr := ((h.legal.mp hp).relevel hpb).union hm hf
  obtain ⟨v, hvK, hv, huv, hn, hfil⟩ := hh _ ha' haK _ hβ _ ((h.at_stage hb).mp hr).1
    (union_in_model hK hpK hsK)
  refine ⟨v, hvK, hv, hn.on_stage hl' ha hβ', fun _ hx ↦ huv (left_union _ _ hx),
    fun _ hx ↦ hu.before (hn.before hx), hfil, ht v (h.legal.mp hv).fn huv ?_⟩
  exact fun c _ ↦ hn.bound (hu.bound hl) c

end Run

end TopologyByExample.Forcing.VariableLadders
