/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Tests
public import TopologyByExample.Forcing.VariableLadders.Models

/-!
# The levels of the forcing

We keep all conditions in the full forcing and use a bound on the
first coordinates to specify the level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

/-- All stages, including the last. -/
def stages (V : Set ZFSet.{u}) [TransitiveModel V] := insert (aleph2In V) (aleph2In V)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {D : Edges.{u}}
variable {B a b c p q θ K : ZFSet.{u}}

theorem stages_mem : stages V ∈ V := insert_mem aleph2In_mem aleph2In_mem

theorem last_stage : aleph2In V ∈ stages V := ZFSet.mem_insert _ _

theorem stage_sub (hb : b ∈ stages V) : b ⊆ aleph2In V := by
  rcases ZFSet.mem_insert_iff.mp hb with rfl | h
  · exact fun _ hx ↦ hx
  exact isOrdinal_aleph2In.subset_of_mem h

theorem stage_ord (hb : b ∈ stages V) : ZFSet.IsOrdinal b := by
  rcases ZFSet.mem_insert_iff.mp hb with rfl | h
  · exact isOrdinal_aleph2In
  exact isOrdinal_aleph2In.mem h

theorem earlier_stage (hb : b ∈ stages V) (hc : c ∈ b) : c ∈ stages V :=
  ZFSet.mem_insert_of_mem _ (stage_sub hb hc)

theorem under_stage (hb : b ∈ stages V) (ha : ZFSet.IsOrdinal a) (hab : a ⊆ b) :
    a ∈ stages V := by
  rcases ha.mem_trichotomous (stage_ord hb) with h | rfl | h
  · exact earlier_stage hb h
  · exact hb
  exact (ZFSet.mem_irrefl _ (hab h)).elim

theorem Edges.Legal.relevel (hp : D.Legal V B b p) (ha : p ⊆ entries V a) :
    D.Legal V B a p :=
  ⟨hp.mem, ha, hp.count, hp.fn, fun c _ _ he ↦ hp.obeys_all c he⟩

namespace Run

variable (h : Run M D B)

theorem at_stage (hb : b ∈ stages M.carrier) :
    D.Legal M.carrier B b p ↔ p ∈ h.order.P ∧ p ⊆ entries M.carrier b :=
  ⟨fun hp ↦ ⟨h.legal.mpr (hp.larger (stage_sub hb)), hp.sub⟩,
    fun ⟨hp, hs⟩ ↦ (h.legal.mp hp).relevel hs⟩

theorem part_legal (ha : a ∈ stages M.carrier) (hp : p ∈ h.order.P) :
    D.Legal M.carrier B a (part M.carrier p a) :=
  (h.legal.mp hp).prefix h.book.toTables (trans stages_mem ha) (stage_ord ha) (stage_sub ha)

theorem part_mem_order (ha : a ∈ stages M.carrier) (hp : p ∈ h.order.P) :
    part M.carrier p a ∈ h.order.P :=
  ((h.at_stage ha).mp (h.part_legal ha hp)).1

end Run

end TopologyByExample.Forcing.VariableLadders
