/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Intervals
public import TopologyByExample.Forcing.Internal.LeastClosure

/-!
# Canonical tables for all projections in the ground model

The relation of facts is the least internal relation closed under the
three rules. It depends only on the given book of orders, alphabets
and one-step tables. In particular choices of the external realizations
of the tables have no effect on the resulting codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o o' i j f δ Y E A B : ZFSet.{u}} {K : C.Iter f δ} (L : LabelPlan K o Y E)

/-- Every representable graph belongs to one fixed internal powerset. -/
theorem graph_mem {I : C.Iter f i} (ha : Code I.augmented (apply Y i) A) :
    A ∈ powersetIn M.carrier L.domain :=
  (mem_powersetIn L.domain_mem).mpr ⟨ha.mem, fun _ h ↦ L.domain_sub I (ha.sub h)⟩

/-- A canonical table of all graph codes and their projected graphs. -/
def projectionTable (i j : ZFSet.{u}) :=
  ZFSet.pairSep (fun A B ↦ L.Valid j A ∧ L.IsLayer B L.facts i j A)
    (powersetIn M.carrier L.domain) (powersetIn M.carrier L.domain)

theorem table_mem : ∀ i ∈ M.carrier, ∀ j ∈ M.carrier, L.projectionTable i j ∈ M.carrier := by
  have hb := L.closure.mem
  intro i hi j hj
  have hp := powersetIn_mem L.domain_mem
  exact pairSep_mem (by bookdef [L.def_valid, L.def_isLayer]) hp hp

/-- Any realization of an interval is represented by its canonical table. -/
theorem represents {I : C.Iter f i} {J : C.Iter f j} {ho : o ⊆ i} {h : i ⊆ j} {hj : j ⊆ δ}
    (P : L.Projection I J ho h hj) : P.map.Represents (L.projectionTable i j) := by
  constructor
  · intro a
    obtain ⟨A, ha⟩ := a.exists_realizes (L.alphabet J)
    have hb := P.realizes a A ha
    exact ⟨A, _, Filling.pair_mem_pairSep.mpr
      ⟨L.graph_mem ha.code, L.graph_mem hb.code, (L.valid_iff J ha.code.mem).mpr ⟨a, ha⟩, rfl⟩,
      ha, hb⟩
  intro A B hab
  obtain ⟨ha, -, hv, e⟩ := Filling.pair_mem_pairSep.mp hab
  obtain ⟨a, ha⟩ := (L.valid_iff J ((mem_powersetIn L.domain_mem).mp ha).1).mp hv
  unfold IsLayer at e
  exact ⟨a, ha, e.symm ▸ P.realizes a A ha⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
