/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Values
public import TopologyByExample.Forcing.VariableLadders.Bundle

/-!
# Reading inside the model

Precompute two tables. One gives a dense request for each argument.
The other gives the possible responses to the request by a condition.
Both can be read by taking sections in the elementary submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P W F x q i : ZFSet.{u}}

/-- Values available at an argument for a given assignment. -/
def responses (P W F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z i ↦ ∃ x ∈ W, ∃ q ∈ P, z = ZFSet.pair x q ∧ Accept F (ZFSet.pair x i) q)
    (ZFSet.prod W P) W

/-- Assignments with at least one value at the specified argument. -/
def requests (P W F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x q ↦ ∃ i ∈ W, Accept F (ZFSet.pair x i) q) W P

theorem responses_mem (hp : P ∈ V) (hw : W ∈ V) (hf : F ∈ V) : responses P W F ∈ V :=
  pairSep_mem (by unfold Accept; zfdef) (prod_mem hw hp) hw

theorem requests_mem (hp : P ∈ V) (hw : W ∈ V) (hf : F ∈ V) : requests P W F ∈ V :=
  pairSep_mem (by unfold Accept; zfdef) hw hp

theorem mem_responses : mark x q i ∈ responses P W F ↔
    x ∈ W ∧ q ∈ P ∧ i ∈ W ∧ Accept F (ZFSet.pair x i) q := by
  constructor
  · intro h
    obtain ⟨_, _, _, hi, he, _, hx, _, hq, hu, ha⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu
    exact ⟨hx, hq, hi, ha⟩
  · rintro ⟨hx, hq, hi, ha⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, hq⟩, _, hi, rfl,
      x, hx, q, hq, rfl, ha⟩

/-- A value below e at every argument below e. -/
def Closed (F e q : ZFSet.{u}) : Prop :=
  ∀ x ∈ e, ∃ i ∈ e, Accept F (ZFSet.pair x i) q

variable {M : CTM.{u}} {D : Edges.{u}} {B a p θ K U t : ZFSet.{u}}
variable {G : Set ZFSet.{u}} {h : Run M D B} {hG : IsGeneric h.order G}

theorem Bundle.closed (b : Bundle h hG a p θ K U) (hw : aleph1In M.carrier ∈ K)
    (hf : F ∈ M.carrier) (hr : Ready h.order.P p (aleph1In M.carrier) (aleph1In M.carrier) F)
    (hd : requests h.order.P (aleph1In M.carrier) F ∈ K)
    (hs : responses h.order.P (aleph1In M.carrier) F ∈ K)
    (ht : ∀ r ∈ U, r ⊆ t) : Closed F (Model.height (M.extend _ hG).carrier K) t := by
  intro x hx
  obtain ⟨hxk, hx'⟩ := ZFSet.mem_inter.mp hx
  rw [h.aleph1 hG] at hx'
  let W := aleph1In M.carrier
  let A := ZFSet.sep (fun q ↦ ZFSet.pair x q ∈ requests h.order.P W F) (h.tail G a p)
  have ha : A ∈ K := b.model.section_mem b.tail hd hxk
  have hd' : DenseFor (h.tail G a p) A := by
    refine ⟨ZFSet.sep_subset, fun r hr' ↦ ?_⟩
    have hxm := trans aleph1In_mem hx'
    obtain ⟨q, hq, hrq, hval⟩ := h.refine_tail hG b.index hr'
      (R := fun q ↦ ∃ i ∈ W, Accept F (ZFSet.pair x i) q)
      (by unfold W Accept; zfdef) (hr _ hx')
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, ZFSet.mem_pairSep.mpr
      ⟨_, hx', _, ((h.mem_tail hG).mp hq).1, rfl, hval⟩⟩, hrq⟩
  obtain ⟨q, hq, hq'⟩ := b.run.meets _ ha hd'
  obtain ⟨_, _, _, hqP, he, i, hi, hval⟩ := ZFSet.mem_pairSep.mp (ZFSet.mem_sep.mp hq').2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hqk := (ZFSet.mem_inter.mp (b.run.sub hq)).2
  obtain ⟨j, hj, hj'⟩ := b.model.pick (b.model.section_mem hw hs (b.model.pair hxk hqk))
    ⟨i, ZFSet.mem_sep.mpr ⟨hi, mem_responses.mpr ⟨hx', hqP, hi, hval⟩⟩⟩
  obtain ⟨hwj, hsj⟩ := ZFSet.mem_sep.mp hj'
  exact ⟨j, ZFSet.mem_inter.mpr ⟨hj, (h.aleph1 hG).symm ▸ hwj⟩,
    (mem_responses.mp hsj).2.2.2.mono (ht _ hq)⟩

end TopologyByExample.Forcing.VariableLadders
