/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Colourings
public import TopologyByExample.Forcing.VariableLadders.Masters
public import TopologyByExample.Forcing.NoNewReals.GCH

/-!
# The forcing of variable cuts over a countable transitive model

A stationary set off the ladders suffices to keep every countable
sequence old at each initial segment. The chain condition and the
size bound then preserve GCH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open NoNewReals

/-- Input for the simultaneous forcing. -/
structure Run (M : CTM.{u}) (D : Edges.{u}) (B : ZFSet.{u}) : Prop where
  /-- The ground model satisfies GCH. -/
  gch : GCHIn M.carrier
  /-- The ladders have increasing tips and natural thresholds. -/
  valid : D.Valid M.carrier
  /-- The positive labellings are provided for all names. -/
  book : D.Book M.carrier B
  /-- There are stationarily many heights with no ladder. -/
  outside : ∃ T, IsStationaryIn M.carrier T ∧ ∀ e ∈ T, e ∉ D.E

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B p q : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The full forcing. -/
abbrev order (h : Run M D B) : ForcingPoset M.carrier :=
  h.valid.order h.book.mem aleph2In_mem

theorem legal (h : Run M D B) : p ∈ h.order.P ↔ D.Legal M.carrier B (aleph2In M.carrier) p :=
  h.valid.mem_order h.book.mem aleph2In_mem

theorem le (h : Run M D B) :
    h.order.Le p q ↔ p ∈ h.order.P ∧ q ∈ h.order.P ∧ q ⊆ p := supersetPoset_le

theorem masters (h : Run M D B) : HasMasters h.order :=
  let ⟨_, ht, hd⟩ := h.outside
  h.valid.masters h.book.mem aleph2In_mem ht hd

theorem noNew (h : Run M D B) : NoNew h.order := h.masters.noNew

theorem aleph1 (h : Run M D B) (hG : IsGeneric h.order G) :
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
  (h.noNew.shortSequences hG).aleph1 omega_mem_aleph1In

theorem ch (h : Run M D B) : CHIn M.carrier := gchIn_implies_chIn h.gch

theorem last_gch (h : Run M D B) (hG : IsGeneric h.order G) :
    GCHIn (M.extend _ hG).carrier :=
  h.noNew.gchIn_of_small hG h.gch (h.valid.aleph2cc h.book.mem h.ch)
    (fun _ hp ↦ (h.legal.mp hp).small)

theorem last_valid (h : Run M D B) (hG : IsGeneric h.order G) :
    D.Valid (M.extend _ hG).carrier := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hv := h.valid
  refine ⟨⟨hs hv.index_mem, hs hv.ladder_mem, ?_, hv.total, hv.uniq, hv.inj, hv.tendsto⟩,
    hs hv.cuts, ?_, hv.thresholds, hv.increasing⟩
  · rw [h.aleph1 hG]
    exact hv.sub
  · rw [h.aleph1 hG]
    exact hv.endpoints

end Run

end TopologyByExample.Forcing.VariableLadders
