/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Selection
public import TopologyByExample.Forcing.NoNewReals.UniformStage

/-!
# Two submodels and a realisation of the prefix

Gather the parameters for the common-names property. In each suitable extension,
the larger submodel contains the smaller one and the graph of the evaluation on
its names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


open NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G G' : Set ZFSet.{u}}
  {θ θ' K N C g E F Y T σ : ZFSet.{u}}

/-- The ground set bounding all tables. -/
abbrev tableSpace (V : Set ZFSet.{u}) [TransitiveModel V] (K : ZFSet.{u}) : ZFSet.{u} :=
  powersetIn V (ZFSet.prod K (finSubsetsIn V (ZFSet.prod K (binPairs V))))

/-- The hypotheses on a prefix and two submodels used to produce common names. -/
structure Setup (P : ForcingPoset M.carrier) (C θ θ' K N g : ZFSet.{u}) : Prop where
  noNew : NoNew P
  aleph1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier
  name : IsName P.P C
  eq : ∀ G (hG : IsGeneric P G), val G C = idealConds (M.extend P hG).carrier
  small : Base P C θ K
  large : Base P C θ' N
  mem : K ∈ N
  tables : tableSpace M.carrier K ∈ N
  dense : MeetsDense P K g

namespace Setup

variable (h : Setup P C θ θ' K N g) (s : Suits P K N g G)
include h s

theorem smallModel : Model (M.extend P s.generic).carrier θ (genericSubmodel P K G) := by
  obtain ⟨q, hq, hg⟩ := s.first
  exact model_extend s.generic (h.aleph1 G s.generic) h.small.model h.small.P_mem
    h.small.le_mem h.small.pow hg hq

theorem largeModel : Model (M.extend P s.generic).carrier θ' (genericSubmodel P N G) := by
  obtain ⟨q, hq, hg⟩ := s.second
  exact model_extend s.generic (h.aleph1 G s.generic) h.large.model h.large.P_mem
    h.large.le_mem h.large.pow hg hq

theorem smallOrder : idealConds (M.extend P s.generic).carrier ∈ genericSubmodel P K G :=
  (mem_genericSubmodel_iff P s.generic.one_mem).mpr
    ⟨C, h.small.name_mem, h.name, h.eq _ _⟩

theorem largeOrder : idealConds (M.extend P s.generic).carrier ∈ genericSubmodel P N G :=
  (mem_genericSubmodel_iff P s.generic.one_mem).mpr
    ⟨C, h.large.name_mem, h.name, h.eq _ _⟩

theorem submodel : genericSubmodel P K G ∈ genericSubmodel P N G := by
  have hs : ({K} : ZFSet.{u}) ∈ N := h.large.model.finite_mem h.mem
    ((Set.finite_singleton K).subset fun _ hx ↦ ZFSet.mem_singleton.mp hx)
    fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ h.mem
  exact (mem_genericSubmodel_iff P s.generic.one_mem).mpr ⟨_, genericSubmodelName_mem_model P
    h.large.model h.large.P_mem h.large.one_mem hs (isCountableIn_singleton h.small.model.elem.1)
      (ZFSet.mem_singleton.mpr rfl), isName_genericSubmodelName P K, rfl⟩

theorem names_large : names P K ∈ genericSubmodel P N G :=
  h.large.sub s.generic (names_mem h.large h.mem)

theorem exists_view : ∃ E ∈ genericSubmodel P N G,
    View (names P K) E (genericSubmodel P K G) (val G) := by
  obtain ⟨e, he, hen, hev⟩ := exists_evalName h.large.model h.large.one_mem
    (names_mem h.large h.mem) fun _ hx ↦ (mem_names.mp hx).2
  refine ⟨val G e, (mem_genericSubmodel_iff P s.generic.one_mem).mpr ⟨_, he, hen, rfl⟩,
    fun σ z ↦ ?_, fun z ↦ ?_⟩
  · rw [hev G s.generic]
    constructor
    · rintro ⟨τ, hτ, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hτ, rfl⟩
    · exact fun ⟨hσ, he⟩ ↦ ⟨σ, hσ, by rw [he]⟩
  · rw [mem_genericSubmodel_iff P s.generic.one_mem]
    exact ⟨fun ⟨σ, hσ, hn, hv⟩ ↦ ⟨σ, mem_names.mpr ⟨hσ, hn⟩, hv.symm⟩,
      fun ⟨σ, hσ, hv⟩ ↦ ⟨σ, (mem_names.mp hσ).1, (mem_names.mp hσ).2, hv.symm⟩⟩

end Setup

end TopologyByExample.Forcing.RandomTrees.IdealChains
