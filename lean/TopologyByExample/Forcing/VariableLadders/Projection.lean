/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Stages

/-!
# Projection of a test to an earlier stage

A projected request asks for an extension of both the current
condition and the original supporting condition. At a successor
we also specify the colour, protect all earlier positions in the
history, and include a bound on the strip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {D : Edges.{u}}
variable {B a b r w T s x j m t u : ZFSet.{u}}

/-- Cover the history on the new strip with high values wherever the
previous condition leaves an argument unassigned. -/
def Covers (V : Set ZFSet.{u}) [TransitiveModel V] (a r u s : ZFSet.{u}) : Prop :=
  ∀ y ∈ aleph1In V, ∀ k ∈ ZFSet.omega, ZFSet.pair y k ∈ s →
    ∃ v ∈ ZFSet.omega, mark a y v ∈ u ∧ (mark a y v ∈ r ∨ k ∈ v)

/-- Requirements for the single new strip at a successor. -/
def Extra (V : Set ZFSet.{u}) [TransitiveModel V] (B a r w s x m u : ZFSet.{u}) : Prop :=
  Says B a (part V u a) x w ∧ Covers V a r u s ∧
    ∀ y ∈ aleph1In V, ∀ v ∈ ZFSet.omega, mark a y v ∈ u → y ∈ m

/-- The indices of a projection. -/
abbrev key (a b r w T : ZFSet.{u}) :=
  ZFSet.pair (mark a b r) (ZFSet.pair w T)

/-- The ticket retained at the earlier stage, with the two supporting conditions. -/
abbrev receipt (V : Set ZFSet.{u}) [TransitiveModel V] (a s x j m t u : ZFSet.{u}) :=
  ZFSet.pair (ticket s x j m (part V u a)) (ZFSet.pair t u)

namespace Run

variable (h : Run M D B)

/-- Data of a possible response. The bound in the projected request may be
higher than the original one. -/
def Response (a b r w T s x j m t u : ZFSet.{u}) : Prop :=
  t ∈ h.order.P ∧ u ∈ h.order.P ∧ u ⊆ entries M.carrier b ∧ r ⊆ u ∧ t ⊆ u ∧
    (∃ l ∈ aleph1In M.carrier, l ⊆ m ∧ ticket s x j l t ∈ T) ∧
    (b = insert a a → Extra M.carrier B a r w s x m u)

/-- Domain of projection parameters. -/
def keys := ZFSet.prod (ZFSet.prod (ZFSet.prod (stages M.carrier) (stages M.carrier)) h.order.P)
  (ZFSet.prod ZFSet.omega h.tests)

/-- The set in which a receipt takes values. -/
def receipts := ZFSet.prod (ZFSet.prod (requestsIn M.carrier) h.order.P)
  (ZFSet.prod h.order.P h.order.P)

theorem keys_mem : h.keys ∈ M.carrier :=
  prod_mem (prod_mem (prod_mem stages_mem stages_mem) h.order.P_mem)
    (prod_mem omega_mem h.tests_mem)

theorem receipts_mem : h.receipts ∈ M.carrier :=
  prod_mem (prod_mem requestsIn_mem h.order.P_mem) (prod_mem h.order.P_mem h.order.P_mem)

theorem mem_keys : key a b r w T ∈ h.keys ↔
    ((a ∈ stages M.carrier ∧ b ∈ stages M.carrier) ∧ r ∈ h.order.P) ∧
      w ∈ ZFSet.omega ∧ T ∈ h.tests := by
  simp only [keys, key, mark, ZFSet.pair_mem_prod]

/-- A definable relation between projection parameters and receipts. -/
def Project (k z : ZFSet.{u}) : Prop :=
  ∃ a ∈ stages M.carrier, ∃ b ∈ stages M.carrier, ∃ r ∈ h.order.P, ∃ w ∈ ZFSet.omega,
  ∃ T ∈ h.tests, k = key a b r w T ∧ ∃ s ∈ beginnings M.carrier (aleph1In M.carrier),
  ∃ x ∈ aleph1In M.carrier, ∃ j ∈ ZFSet.omega, ∃ m ∈ aleph1In M.carrier,
  ∃ t ∈ h.order.P, ∃ u ∈ h.order.P, z = receipt M.carrier a s x j m t u ∧
    h.Response a b r w T s x j m t u

theorem project_def : Definable2 M.carrier h.Project := by
  have hb := h.book.mem
  have hp := h.order.P_mem
  have ha := stages_mem (V := M.carrier)
  have ht := h.tests_mem
  have hs := beginnings_mem (aleph1In_mem (M := M.carrier))
  unfold Project Response Extra Says Covers No Yes receipt ticket request key mark part entries
  zfdef [Edges.def_fn]

end Run

end TopologyByExample.Forcing.VariableLadders
