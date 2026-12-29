/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.History
public import TopologyByExample.Forcing.LadderDiamond.Tables
public import TopologyByExample.Forcing.Cardinals.SmallSets

/-!
# Coding requests at a diamond height

The request is a finite beginning, an ordinal, a natural number
and a bound. A separate ordinal index specifies which relation on
requests is being predicted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

/-- A request using the finite beginning s. -/
abbrev request (s x j m : ZFSet.{u}) := ZFSet.pair s (mark x j m)

/-- All requests on the first uncountable ordinal. -/
def requestsIn (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.prod (beginnings V (aleph1In V))
    (ZFSet.prod (ZFSet.prod (aleph1In V) ZFSet.omega) (aleph1In V))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s x j m d b π δ : ZFSet.{u}}

theorem requestsIn_mem : requestsIn V ∈ V :=
  prod_mem (beginnings_mem aleph1In_mem)
    (prod_mem (prod_mem aleph1In_mem omega_mem) aleph1In_mem)

theorem mem_requestsIn : request s x j m ∈ requestsIn V ↔
    s ∈ beginnings V (aleph1In V) ∧ (x ∈ aleph1In V ∧ j ∈ ZFSet.omega) ∧ m ∈ aleph1In V := by
  rw [requestsIn, request, mark, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]

theorem requestsIn_small : SmallIn V (requestsIn V) := by
  have hw := aleph1In_mem (M := V)
  have hs := hasInjectionIn_refl hw
  have hp := prod_mem hw omega_mem
  have hi := smallIn_prod hw omega_mem hs (smallIn_of_isCountableIn omega_mem isCountableIn_omega)
  exact smallIn_prod (finSubsetsIn_mem hp) (prod_mem hp hw)
    (hasInjectionIn_finSubsetsIn hp hw isCardinalIn_aleph1In omega_subset_aleph1In hi)
    (smallIn_prod hp hw hi hs)

/-- The diamond table and a coding of the requests. -/
structure Guide (V : Set ZFSet.{u}) [TransitiveModel V] (d b π : ZFSet.{u}) : Prop
    extends DiamondTable V d b where
  /-- The coding belongs to the model. -/
  mem : π ∈ V
  /-- The coding is injective. -/
  inj_req : IsInjection (requestsIn V) (aleph1In V) π

theorem exists_guide (h : DiamondIn V) : ∃ d b π, Guide V d b π := by
  obtain ⟨d, b, hd⟩ := DiamondTable.exists_table h
  obtain ⟨π, hm, hi⟩ := requestsIn_small (V := V)
  exact ⟨d, b, π, hd, hm, hi⟩

/-- The prediction with index k at height δ. -/
def Guessed (d b π δ k s x j m : ZFSet.{u}) : Prop :=
  LadderDiamond.read d b δ 1 k (apply π (request s x j m))

/-- The countable positive limit ordinals at which to place the ladders. -/
def places (V : Set ZFSet.{u}) [TransitiveModel V] (d : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun δ ↦ ∅ ∈ δ ∧ (∀ x ∈ δ, ∃ y ∈ δ, x ∈ y) ∧ apply d δ ≠ δ) (aleph1In V)

theorem places_mem (hd : d ∈ V) : places V d ∈ V :=
  sep_mem_of_definable (by zfdef) aleph1In_mem

theorem mem_places : δ ∈ places V d ↔ δ ∈ aleph1In V ∧ ∅ ∈ δ ∧
    (∀ x ∈ δ, ∃ y ∈ δ, x ∈ y) ∧ apply d δ ≠ δ := ZFSet.mem_sep

theorem Guide.outside (h : Guide V d b π) :
    ∃ T, IsStationaryIn V T ∧ ∀ δ ∈ T, δ ∉ places V d := by
  have hw := aleph1In_mem (M := V)
  have ht := h.predicts _ ((mem_powersetIn hw).mpr ⟨hw, fun _ hx ↦ hx⟩)
  refine ⟨_, ht, fun δ hδ he ↦ ?_⟩
  obtain ⟨ho, hfull⟩ := ZFSet.mem_sep.mp hδ
  refine (mem_places.mp he).2.2.2 (hfull.trans (ZFSet.ext fun x ↦ ?_))
  rw [ZFSet.mem_inter, and_iff_right_of_imp (fun hx ↦ isOrdinal_aleph1In.subset_of_mem ho hx)]

end TopologyByExample.Forcing.VariableLadders
