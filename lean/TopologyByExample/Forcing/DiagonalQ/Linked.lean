/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Order
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Linked colourings for the moving rows

A promise can mention only points from the first ground. This keeps the labels
of the ordinary separation forcing in that model. Pull its linked colouring
back along the projection which discards inactive promises.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel FSFrame

variable {V₀ V : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V]
  {X e Y R : ZFSet.{u}} {d : EscapeData.{u}}

local notation "W" => aleph1In V

private theorem ordinary (hsub : V₀ ⊆ V) (hx : X ∈ V₀) (hd : d.In V)
    (hz : d.Z = powersetIn V₀ ZFSet.omega) (hf : d.F = finSubsetsIn V₀ ZFSet.omega) :
    ∃ c ∈ V, ∃ f ∈ V, LinkedPoset d (sepPoset V X (hsub hx)) c f := by
  have ho : ZFSet.omega.{u} ∈ V₀ := omega_mem
  have ht : rndBinSeqs.{u} ∈ V₀ := rndBinSeqs_mem
  obtain ⟨n, hn, hni⟩ := isCountableIn_prod ho ht isCountableIn_omega isCountableIn_rndBinSeqs
  refine exists_sepLinked (hsub hx) hd (hsub hn) hni
    (hf.trans (finSubsetsIn_eq_of_subset hsub ho).symm) fun E hE ↦ ?_
  have hp := prod_mem ho hx
  change E ∈ finSubsetsIn V (ZFSet.prod ZFSet.omega X) at hE
  rw [finSubsetsIn_eq_of_subset hsub hp] at hE
  have hE₀ := trans (finSubsetsIn_mem hp) hE
  have hs := ((mem_finSubsetsIn_iff hp).mp hE).1
  rw [hz, mem_powersetIn ho]
  refine ⟨?_, ZFSet.sep_subset⟩
  have hr : Definable1 V₀ fun m ↦ ∃ k ∈ ZFSet.omega, ∃ s ∈ rndBinSeqs.{u},
      ZFSet.pair (ZFSet.pair k s) m ∈ n ∧ ∃ x ∈ X, ZFSet.pair k x ∈ E ∧ s ⊆ x := by zfdef
  refine sep_mem_of_definable (hr.of_iff fun ρ _ ↦ ?_) ho
  refine exists_congr fun k ↦ and_congr_right fun _ ↦ exists_congr fun s ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  exact ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, h⟩ ↦ ⟨x, (ZFSet.pair_mem_prod.mp (hs h.1)).2, h⟩⟩

private theorem pull (he : Labels V X e) (hY : Y ∈ V) {f L : ZFSet.{u}} (hf : f ∈ V)
    (hL : L ∈ V) (h : ZFSet.IsFunc (sepP V X) L f) :
    ∃ a ∈ V, ZFSet.IsFunc W L a ∧
      ∀ i ∈ W, ∀ x, ZFSet.pair i x ∈ a → ZFSet.pair (project e Y i) x ∈ f := by
  have he' := he.mem
  obtain ⟨a, ha, hfn, hav⟩ := exists_selector_of_definable aleph1In_mem hL
    (P := fun i x ↦ ZFSet.pair (project e Y i) x ∈ f)
    (by unfold project pos neg pairFst pairSnd; zfdef) fun i hi ↦
      ⟨_, apply_mem_codomain h (he.project_mem Y hi), pair_apply_mem_of_isFunc h
        (he.project_mem Y hi)⟩
  exact ⟨a, ha, hfn, fun i hi _ hix ↦ (pair_mem_iff_apply_eq hfn hi).mp hix ▸ hav i hi⟩

theorem Order.localOrder (h : Order W e Y R) (he : Labels V X e) (hY : Y ∈ V)
    (hsub : V₀ ⊆ V) (hx : X ∈ V₀) (hd : d.In V) (hw : d.W = W)
    (hz : d.Z = powersetIn V₀ ZFSet.omega) (hf : d.F = finSubsetsIn V₀ ZFSet.omega) :
    Local V d W R := by
  obtain ⟨c, hc, f, hF, hlink⟩ := ordinary hsub hx hd hz hf
  obtain ⟨a, ha, ha', h1⟩ := pull he hY hc omega_mem hlink.colour
  obtain ⟨b, hb, hb', h2⟩ := pull he hY hF hd.Z hlink.label
  refine ⟨h.pre he, h.centred he, a, ha, b, hb, hw.symm ▸ ha', hw.symm ▸ hb', ?_⟩
  rw [hw]
  intro p hp q hq hpq n hn hqn z hz hqz
  obtain ⟨O, ho, hd', ht⟩ := hlink.compat _ _ (h.proj_le he hp hq hpq) n hn
    (h1 _ hq _ hqn) _ hz (h2 _ hq _ hqz)
  refine ⟨O, ho, hd', fun r hr hrn z' hz' hrz hr' ↦ h.compat he hp hr ?_⟩
  exact ht _ (he.project_mem Y hr) (h1 _ hr _ hrn) _ hz' (h2 _ hr _ hrz) hr'

end TopologyByExample.Forcing.DiagonalQ
