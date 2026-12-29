/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Projection

/-!
# Passing between a test and its projection

Keep receipts in the countable model. Taking the domain forgets
their witnesses. Elementarity recovers the two conditions of a
receipt whenever a ticket in that domain belongs to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a b r w T s x j m t u z K θ : ZFSet.{u}}
variable (h : Run M D B)

/-- The receipts for one projection. -/
def slips (a b r w T : ZFSet.{u}) :=
  ZFSet.sep (h.Project (key a b r w T)) h.receipts

/-- Models containing the necessary receipts. -/
def Projects (K : ZFSet.{u}) : Prop :=
  ∀ k ∈ h.keys, k ∈ K → ZFSet.sep (h.Project k) h.receipts ∈ K

theorem projects : WithParameter M.carrier h.Projects :=
  WithParameter.sections h.keys_mem h.receipts_mem h.project_def

/-- The test at the earlier level. -/
def projected (a b r w T : ZFSet.{u}) := dom (h.slips a b r w T)

variable {h}

theorem Projects.slips_mem (hc : h.Projects K) (hK : Model M.carrier θ K)
    (ha : a ∈ stages M.carrier) (haK : a ∈ K) (hb : b ∈ stages M.carrier) (hbK : b ∈ K)
    (hr : r ∈ h.order.P) (hrK : r ∈ K) (hw : w ∈ ZFSet.omega)
    (hT : T ∈ h.tests) (hTK : T ∈ K) : h.slips a b r w T ∈ K :=
  hc _ (h.mem_keys.mpr ⟨⟨⟨ha, hb⟩, hr⟩, hw, hT⟩)
    (hK.pair (hK.pair (hK.pair haK hbK) hrK)
      (hK.pair (hK.countable_subset (hK.omega_mem haK) isCountableIn_omega hw) hTK))

theorem projected_test (hK : Model M.carrier θ K) (hs : h.slips a b r w T ∈ K) :
    h.projected a b r w T ∈ h.tests := by
  refine (mem_powersetIn (prod_mem requestsIn_mem h.order.P_mem)).mpr
    ⟨hK.trans (domain_mem hK hs), fun z hz ↦ ?_⟩
  obtain ⟨_, hp⟩ := mem_dom.mp hz
  exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hp).1).1

theorem Response.gives (hr : h.Response a b r w T s x j m t u)
    (hk : key a b r w T ∈ h.keys) (hz : request s x j m ∈ requestsIn M.carrier) :
    ticket s x j m (part M.carrier u a) ∈ h.projected a b r w T := by
  obtain ⟨⟨⟨ha, hb⟩, hp⟩, hw, ht⟩ := h.mem_keys.mp hk
  obtain ⟨hs, ⟨hx, hj⟩, hm⟩ := mem_requestsIn.mp hz
  refine mem_dom.mpr ⟨ZFSet.pair t u, ZFSet.mem_sep.mpr ⟨?_, a, ha, b, hb, r, hp, w, hw, T,
    ht, rfl, s, hs, x, hx, j, hj, m, hm, t, hr.1, u, hr.2.1, rfl, hr⟩⟩
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz,
    h.part_mem_order ha hr.2.1⟩, ZFSet.pair_mem_prod.mpr ⟨hr.1, hr.2.1⟩⟩

theorem receipt_witness (hK : Model M.carrier θ K) (hs : h.slips a b r w T ∈ K)
    (hz : ticket s x j m z ∈ K) (hp : ticket s x j m z ∈ h.projected a b r w T) :
    ∃ t ∈ K, ∃ u ∈ K, z = part M.carrier u a ∧ h.Response a b r w T s x j m t u := by
  obtain ⟨y, hy, hmem⟩ := witness_in_model hK hs hz hp
  obtain ⟨a', -, b', -, r', -, w', -, T', -, he, s', -, x', -, j', -, m', -, t, -, u, -, he', hR⟩ :=
    (ZFSet.mem_sep.mp hmem).2
  simp only [key, mark, ZFSet.pair_inj] at he
  obtain ⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl, rfl⟩ := he
  obtain ⟨ht, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨hh, rfl⟩ := ZFSet.pair_inj.mp ht
  obtain ⟨rfl, rfl, rfl, rfl⟩ := request_inj.mp hh
  exact ⟨t, (hK.unpair hy).1, u, (hK.unpair hy).2, rfl, hR⟩

end Run

end TopologyByExample.Forcing.VariableLadders
