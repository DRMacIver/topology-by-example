/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Outer

/-!
# Extending a state at a limit stage

A state has a good prefix in the outer model and a condition in
the inner model. First answer the projected test in the inner model.
Then use induction and the choices in the outer model to move
the prefix past the requested coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {M : CTM.{u}} {D : Edges.{u}}
variable {B a b c x q r p u K H θ η β T n : ZFSet.{u}}

theorem above_two (hK : Model M.carrier θ K) (hl : IsLimitOrdinal b)
    (ha : a ∈ b) (hak : a ∈ K) (hx : x ∈ b) (hxk : x ∈ K) :
    ∃ c ∈ b, c ∈ K ∧ a ∈ c ∧ x ∈ c := by
  have hs {i} (hi : i ∈ K) := elemSubmodel_insert_mem hK.mem hK.regular hK.omega hK.elem.2.2 hi hi
  rcases (hl.1.mem ha).mem_trichotomous (hl.1.mem hx) with h | rfl | h
  · exact ⟨_, hl.2.2 _ hx, hs hxk, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩
  · exact ⟨_, hl.2.2 _ ha, hs hak, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
  exact ⟨_, hl.2.2 _ ha, hs hak, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h⟩

namespace Run

variable (h : Run M D B)

/-- A pair of conditions and the current prefix length. -/
structure State (K H b a q r : ZFSet.{u}) : Prop where
  earlier : a ∈ b
  index : a ∈ K
  outer : q ∈ H
  legal : D.Legal M.carrier B a q
  good : h.Good K a q
  inner : r ∈ K
  full : D.Legal M.carrier B b r
  sub : part M.carrier r a ⊆ q

/-- The requirements of a single task. -/
def Progress (K b T n x β a q r c p u : ZFSet.{u}) : Prop :=
  a ∈ c ∧ x ∈ c ∧ q ⊆ p ∧ r ⊆ u ∧ (∀ i ∈ strips q, Filled p i β) ∧ h.Settled K b q u T n

variable {h}

theorem Prepared.respond (hc : h.Prepared θ K) (hb : b ∈ stages M.carrier) (hbK : b ∈ K)
    (hl : IsLimitOrdinal b) (hs : h.State K H b a q r)
    (ht : T ∈ h.tests) (hk : T ∈ K) (hn : n ∈ ZFSet.omega) :
    ∃ u ∈ K, u ∈ h.order.P ∧ u ⊆ entries M.carrier b ∧ r ⊆ u ∧
      part M.carrier u a ⊆ q ∧ h.Settled K b q u T n := by
  have hP := ((h.at_stage hb).mp hs.full).1
  obtain ⟨_, _, _, hh⟩ := hc.projects.trial hc.model hc.edge (earlier_stage hb hs.earlier)
    hs.index hb hbK hP hs.inner ZFSet.omega_zero ht hk hs.good hs.legal.sub hn
  rcases hh with hh | ⟨u, hu, hf⟩
  · have hid : r ⊆ r := fun _ hz ↦ hz
    refine ⟨r, hs.inner, hP, hs.full.sub, hid, hs.sub, hh r hid fun he ↦ ?_⟩
    exact (ZFSet.mem_irrefl _ (he.symm ▸ hl.2.2 _ hs.earlier : b ∈ b)).elim
  obtain ⟨huK, hu, hub, hru, huq, -⟩ := hu
  exact ⟨u, huK, hu, hub, hru, huq, hf⟩

theorem Prepared.progress (hc : h.Prepared θ K) (ho : h.Outer K η H)
    (hb : b ∈ stages M.carrier) (hbK : b ∈ K) (hl : IsLimitOrdinal b)
    (ih : ∀ c ∈ b, c ∈ K → h.Lifts K c) (hs : h.State K H b a q r)
    (ht : T ∈ h.tests) (hk : T ∈ K) (hn : n ∈ ZFSet.omega) (hx : x ∈ b) (hxK : x ∈ K)
    (hβ : β ∈ Model.height M.carrier H) :
    ∃ c p u, h.State K H b c p u ∧ h.Progress K b T n x β a q r c p u := by
  obtain ⟨u, huK, hu, hub, hru, huq, hf⟩ := hc.respond hb hbK hl hs ht hk hn
  obtain ⟨c, hcb, hcK, hac, hxc⟩ := above_two hc.model hl hs.earlier hs.index hx hxK
  have ha := earlier_stage hb hs.earlier
  have hc' := earlier_stage hb hcb
  have hsub := (stage_ord hc').subset_of_mem hac
  have htK := part_in_model hc.model huK hcK
  have ht' := h.part_legal hc' hu
  have he := ih _ hcb hcK _ ha hs.index hsub _ hs.legal hs.good _ htK ht'
    (by rw [part_part hsub]; exact huq)
  obtain ⟨p, hpH, hp, hg, hqp, htp, hfill⟩ := ho.choices _ hc' hcK _
    ((h.at_stage ha).mp hs.legal).1 hs.outer _ (h.part_mem_order hc' hu) htK _ hβ he
  exact ⟨c, p, u, ⟨hcb, hcK, hpH, hp, hg, huK, (h.at_stage hb).mpr ⟨hu, hub⟩, htp⟩,
    hac, hxc, hqp, hru, hfill, hf⟩

end Run

end TopologyByExample.Forcing.VariableLadders
