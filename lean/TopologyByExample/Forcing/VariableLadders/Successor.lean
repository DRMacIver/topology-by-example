/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Single
import TopologyByExample.Forcing.PPoint.LimitMaster

/-!
# Extending good conditions by a successor step

First extend the prefix while deciding the colour of the height.
The run on the new strip then yields a good common extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a b c q r K θ : ZFSet.{u}}
variable (h : Run M D B)

/-- A common extension of a good condition and a compatible later condition. -/
def Extend (K b q r : ZFSet.{u}) : Prop :=
  ∃ p, D.Legal M.carrier B b p ∧ h.Good K b p ∧ q ⊆ p ∧ r ⊆ p

/-- The induction hypothesis at level b. The new condition r is in K.
The good condition q on an earlier segment need not belong to K. -/
def Lifts (K b : ZFSet.{u}) : Prop :=
  ∀ a ∈ stages M.carrier, a ∈ K → a ⊆ b → ∀ q, D.Legal M.carrier B a q → h.Good K a q →
    ∀ r ∈ K, D.Legal M.carrier B b r → part M.carrier r a ⊆ q → h.Extend K b q r

variable {h}

theorem Extend.earlier (hp : h.Extend K b q r) {q' : ZFSet.{u}} (hs : q' ⊆ q) :
    h.Extend K b q' r := by
  obtain ⟨p, hp, hg, hq, hr⟩ := hp
  exact ⟨_, hp, hg, fun _ hx ↦ hq (hs hx), hr⟩

theorem extend_same (hq : D.Legal M.carrier B b q) (hg : h.Good K b q)
    (hr : D.Legal M.carrier B b r) (hrq : part M.carrier r b ⊆ q) : h.Extend K b q r := by
  rw [part_id hr.sub] at hrq
  exact ⟨q, hq, hg, fun _ hx ↦ hx, hrq⟩

theorem part_in_model (hK : Model M.carrier θ K) (hr : r ∈ K) (ha : a ∈ K) :
    part M.carrier r a ∈ K :=
  hK.restrict_mem hr (hK.prod_mem ha (hK.aleph1 ha))

theorem stage_lt (ha : a ∈ stages M.carrier) (hb : b ∈ stages M.carrier)
    (hab : a ⊆ b) (hne : a ≠ b) : a ∈ b := by
  exact (((stage_ord ha).subset_iff_eq_or_mem (stage_ord hb)).mp hab).resolve_left hne

theorem Prepared.successor (hc : h.Prepared θ K) (hb : b ∈ stages M.carrier) (hbK : b ∈ K)
    (he : b = insert c c) (ih : h.Lifts K c) : h.Lifts K b := by
  intro a ha haK hab q hq hg r hrK hr hrq
  by_cases hn : a = b
  · subst a
    exact extend_same hq hg hr hrq
  have hc' : c ∈ b := he ▸ ZFSet.mem_insert _ _
  have hcK : c ∈ K := by
    have hmem := hc.model.sUnion_mem hbK
    rwa [he, sUnion_insert_self ((stage_ord hb).mem hc')] at hmem
  have hac : a ⊆ c := by
    rcases ZFSet.mem_insert_iff.mp (he ▸ stage_lt ha hb hab hn : a ∈ insert c c) with rfl | h
    · exact fun _ hx ↦ hx
    exact ((stage_ord hb).mem hc').subset_of_mem h
  have hcM := earlier_stage hb hc'
  have hp := h.part_legal hcM ((h.at_stage hb).mp hr).1
  obtain ⟨p, hp', hpG, hqp, hrp⟩ := ih _ ha haK hac _ hq hg _
    (part_in_model hc.model hrK hcK) hp (by rw [part_part hac]; exact hrq)
  obtain ⟨p', hp'', hpp, w, hw, hs⟩ := h.book.toTables.decide (stage_sub hb hc') hp'
    (Model.height M.carrier K)
  obtain ⟨U, f, hU⟩ := hc.strip hcK hb hbK he hp'' (hpG.mono hpp) hw hs hr hrK
    (fun _ hx ↦ hpp (hrp hx))
  exact Extend.earlier (hU.finish hc hb he hp'') (fun _ hx ↦ hpp (hqp hx))

end Run

end TopologyByExample.Forcing.VariableLadders
