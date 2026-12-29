/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Induction
public import TopologyByExample.Forcing.VariableLadders.Values

/-!
# One ladder where a name misses infinitely often

A single test lists all accepted values of the name. Readiness
excludes the negative answer at every history, so a good condition
forces equality with the threshold arbitrarily far along the ladder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {M : CTM.{u}} {D : Edges.{u}} {B F K q s x j m t : ZFSet.{u}}

/-- Positive labels give the thresholds themselves at infinitely many positions. -/
def Edges.Misses (D : Edges.{u}) (F q : ZFSet.{u}) : Prop :=
  ∃ e ∈ D.E, ∀ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, n ∈ i ∧
    Accept F (ZFSet.pair (D.tip e i) (D.cut e i)) q

theorem Edges.Valid.misses_def (h : D.Valid M.carrier) (hF : F ∈ M.carrier) :
    Definable1 M.carrier (D.Misses F) := by
  have he := h.index_mem
  have hl := h.ladder_mem
  have hc := h.cuts
  unfold Misses Accept tip cut
  zfdef

namespace Run

variable (h : Run M D B)

/-- Ask for the value at any argument, regardless of history. -/
def ask (F : ZFSet.{u}) := ZFSet.sep (fun z ↦
  ∃ s ∈ beginnings M.carrier (aleph1In M.carrier), ∃ x ∈ aleph1In M.carrier,
    ∃ j ∈ ZFSet.omega, ∃ t ∈ h.order.P, z = ticket s x j ∅ t ∧ Accept F (ZFSet.pair x j) t)
  (ZFSet.prod (requestsIn M.carrier) h.order.P)

theorem ask_test (hF : F ∈ M.carrier) : h.ask F ∈ h.tests := by
  have hp := h.order.P_mem
  have hs := beginnings_mem (aleph1In_mem (M := M.carrier))
  apply (mem_powersetIn (prod_mem requestsIn_mem hp)).mpr
  exact ⟨sep_mem_of_definable (by unfold Accept; zfdef) (prod_mem requestsIn_mem hp),
    ZFSet.sep_subset⟩

theorem ask_accept (ht : ticket s x j m t ∈ h.ask F) : Accept F (ZFSet.pair x j) t := by
  obtain ⟨_, _, _, _, _, _, _, _, he, ha⟩ := (ZFSet.mem_sep.mp ht).2
  obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl, rfl, rfl⟩ := request_inj.mp he'
  exact ha

variable {h}

theorem Good.misses (hg : h.Good K (aleph2In M.carrier) q) (hq : q ∈ h.order.P)
    (he : Model.height M.carrier K ∈ D.E) (hF : F ∈ M.carrier) (ha : h.ask F ∈ K)
    (hr : Ready h.order.P q (aleph1In M.carrier) ZFSet.omega F) :
    D.Misses F q := by
  refine ⟨_, he, fun n hn ↦ ?_⟩
  obtain ⟨i, hi, hni, hh⟩ := hg.occurs he (h.ask_test hF) ha hn
  refine ⟨_, hi, hni, ?_⟩
  rcases hh with hh | ⟨m, _, t, _, _, ht, _, htq⟩
  · have hx := h.valid.sub he
    have hs := beginnings_mono hx (h.valid.past_mem he hi)
    obtain ⟨t, ht, hqt, j, hj, hm⟩ := hr _ hx _ hq (fun _ h ↦ h)
    have hz := omega_subset_aleph1In (M := M.carrier) ZFSet.omega_zero
    have ht' := h.legal.mp ht
    refine (hh _ hj _ hz _ ht ?_ ht'.sub
      (sub_function ht'.fn (union_inside hqt (fun _ h ↦ h)))).elim
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨mem_requestsIn.mpr ⟨hs, ⟨hx, hj⟩, hz⟩, ht⟩, _, hs, _, hx, _, hj, _, ht, rfl, hm⟩
  exact (h.ask_accept ht).mono htq

end Run

end TopologyByExample.Forcing.VariableLadders
