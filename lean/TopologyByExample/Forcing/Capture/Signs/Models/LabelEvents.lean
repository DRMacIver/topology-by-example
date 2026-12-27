/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Construct
public import TopologyByExample.Forcing.Capture.Signs.Models.EventTables

/-!
# Events for projecting a variable graph

The input address picks a canonical graph column. The label
projection is then evaluated on this column using the same relation
on all pairs of stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents Capture.Trace CaptureSmall.Germ

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j f δ Y E X S A p u : ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}
  {J : C.Iter f j} (L : LabelPlan K o Y E)

/-- A condition puts the specified triple in the output graph. -/
def ReadsLabel (S i j A p u : ZFSet.{u}) :=
  ∃ t ∈ S, ∃ n ∈ ZFSet.omega, ∃ z ∈ S,
    u = ZFSet.pair (ZFSet.pair t n) z ∧ At (L.result i j (L.column j A (ZFSet.pair t n))) p z

private def IsColumn (D j A u : ZFSet.{u}) := D = L.column j A u

theorem def_readsLabel (hs : S ∈ M.carrier) : Def5 M.carrier (L.ReadsLabel S) := by
  have hf := L.closure.mem
  have hc : Def4 M.carrier L.IsColumn := L.def_column
  have h : Def5 M.carrier fun i j A p u ↦ ∃ t ∈ S, ∃ n ∈ ZFSet.omega, ∃ z ∈ S,
      u = ZFSet.pair (ZFSet.pair t n) z ∧
        ∃ D ∈ M.carrier, L.IsColumn D j A (ZFSet.pair t n) ∧
          ∃ B ∈ M.carrier, L.IsLayer B L.facts i j D ∧ At B p z := by
    bookdef [hc, L.def_isLayer, def_at]
  unfold Def5 at h ⊢
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, ht, _, hn, _, hz, e, D, _, hd, B, _, hb, ha⟩
    unfold IsColumn at hd
    unfold IsLayer at hb
    subst D B
    exact ⟨_, ht, _, hn, _, hz, e, ha⟩
  rintro ⟨t, ht, n, hn, z, hz, e, ha⟩
  have hd := L.column_mem (hρ 1) (hρ 2)
    (pair_mem (trans hs ht) (trans (omega_mem (M := M.carrier)) hn))
  exact ⟨_, ht, _, hn, _, hz, e, _, hd, rfl,
    _, L.layer_mem hf (hρ 0) (hρ 1) hd, rfl, ha⟩

/-- The table exists even at stages where the labels will never be used. -/
theorem labelTable (hs : S ∈ M.carrier) :
    ∃ T ∈ M.carrier, EventTable K S (L.ReadsLabel S) T :=
  K.eventTable hs (L.def_readsLabel hs)

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
