/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.ReadGraph

/-!
# All open graph codes form a ground set

The two requirements are density of the union and disjointness of
different columns. Both are first-order over the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.ElementName

open TransitiveModel CaptureEvents

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {S A : ZFSet.{u}}

/-- A code for a total function to the ground alphabet. -/
def Graph (P : ForcingPoset M.carrier) (S A : ZFSet.{u}) : Prop :=
  Code P S A ∧
    (∀ p ∈ P.P, ∃ q ∈ P.P, P.Le q p ∧ ∃ t ∈ S, At A q t) ∧
    ∀ p ∈ P.P, ∀ t ∈ S, ∀ r ∈ S, At A p t → At A p r → t = r

theorem def_graph (P : ForcingPoset M.carrier) (hs : S ∈ M.carrier) :
    Definable1 M.carrier (Graph P S) := by
  have hp := P.P_mem
  unfold Graph
  zfdef [def_code P hs, definable_le P, def_at]

/-- The internal test recognizes exactly the codes representing element names. -/
theorem graph_iff (hs : S ∈ M.carrier) : Graph P S A ↔ ∃ a : P.ElementName S, a.Realizes A := by
  constructor
  · rintro ⟨hc, hd, hu⟩
    refine of_unique hs hc fun x ↦ ?_
    have ha := hc.mem
    have he : Definable1 M.carrier fun p ↦ ∃ t ∈ S, At A p t := by zfdef [def_at]
    obtain ⟨p, hp, ⟨t, ht, hpt⟩, -⟩ := x.property.meets_definable_denseBelow x.property.one_mem
      he (fun p h _ ↦ hd p h)
    refine ⟨_, ⟨_, hp, hpt⟩, fun r hr ↦ ?_⟩
    obtain ⟨q, hq, hqp, hqr⟩ := hc.meet x.property.toIsFilter hp hr
    exact hu _ (x.property.subset hq) _ (hc.parts hqr).2 _ ht hqr (hc.down hqp hpt)
  rintro ⟨a, ha⟩
  refine ⟨ha.code, ?_, ?_⟩
  · intro p hp
    obtain ⟨G, hg, hpg⟩ := exists_generic M P hp
    obtain ⟨q, hq, hqp, hqt⟩ := ha.code.meet hg.toIsFilter hpg
      ((ha.iff ⟨G, hg⟩ _).mpr rfl)
    exact ⟨_, hg.subset hq, hqp, _, (ha.code.parts hqt).2, hqt⟩
  intro p hp t _ r _ ht hr
  obtain ⟨G, hg, hpg⟩ := exists_generic M P hp
  exact ((ha.iff ⟨G, hg⟩ _).mp ⟨_, hpg, ht⟩).symm.trans ((ha.iff ⟨G, hg⟩ _).mp ⟨_, hpg, hr⟩)

/-- A set of possible representatives for all names in a fixed alphabet. -/
def graphs (P : ForcingPoset M.carrier) (S : ZFSet.{u}) :=
  ZFSet.sep (Graph P S) (powersetIn M.carrier (ZFSet.prod P.P S))

theorem graphs_mem (P : ForcingPoset M.carrier) (hs : S ∈ M.carrier) :
    graphs P S ∈ M.carrier :=
  sep_mem_of_definable (def_graph P hs) (powersetIn_mem (prod_mem P.P_mem hs))

theorem mem_graphs (hs : S ∈ M.carrier) :
    A ∈ graphs P S ↔ ∃ a : P.ElementName S, a.Realizes A := by
  rw [graphs, ZFSet.mem_sep, mem_powersetIn (prod_mem P.P_mem hs), ← graph_iff hs]
  exact and_iff_right_of_imp fun h ↦ ⟨h.1.mem, h.1.sub⟩

end TopologyByExample.Forcing.ForcingPoset.ElementName
