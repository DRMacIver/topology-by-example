/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Tables
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Selecting the responses within the transitive model

A table of names is a subset of the product of the pairs of names with a singleton.
A single choice in the model suffices to build it, selecting one response for each
condition, and translating all answers to names by the evaluation relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {U A E T p B F Y σ τ x S : ZFSet.{u}} {v : ZFSet.{u} → ZFSet.{u}}

/-- The evaluation graph on a set of names, together with its range. -/
structure View (A E U : ZFSet.{u}) (v : ZFSet.{u} → ZFSet.{u}) : Prop where
  graph : ∀ σ z, ZFSet.pair σ z ∈ E ↔ σ ∈ A ∧ z = v σ
  image : ∀ z, z ∈ U ↔ ∃ σ ∈ A, z = v σ

theorem View.maps (h : View A E U v) (hσ : σ ∈ A) : v σ ∈ U :=
  (h.image _).mpr ⟨_, hσ, rfl⟩

theorem View.row (h : View A E U v) (hr : Row A E U T p B)
    (hσ : σ ∈ A) (hp : p = v σ) (hτ : τ ∈ A) :
    ZFSet.pair σ τ ∈ dom T ↔ v τ ∈ B :=
  hr.2 σ hσ ((h.graph _ _).mpr ⟨hσ, hp⟩) τ hτ _ (h.maps hτ) ((h.graph _ _).mpr ⟨hτ, rfl⟩)

/-- Every condition in the submodel admits a response. -/
private theorem exists_response (hU : Covered V U) (hFY : ZFSet.pair F Y ∈ promises V)
    (hp : p ∈ idealConds V) : ∃ B ∈ ctbl V (points V), Responds V U F Y p B := by
  obtain ⟨x, S, rfl⟩ := exists_of_mem_idealConds hp
  obtain ⟨B, hB, hpr⟩ : ∃ B, Mask V U B ∧ (Holds V x F Y → Protects V U F Y x B) := by
    by_cases hh : Holds V x F Y
    · obtain ⟨B, hb, h⟩ := exists_mask hU.mem hU.countable hp hFY hh
      exact ⟨B, hb, fun _ ↦ h⟩
    · exact ⟨∅, Mask.empty, fun h ↦ (hh h).elim⟩
  have h : B ∈ ctbl V (points V) := (mem_ctbl points_mem).mpr ⟨hB.mem, hB.sub_points,
    isCountableIn_of_subset hB.mem hU.mem hB.sub hU.countable⟩
  exact ⟨B, h, (responds_iff h hFY).mpr ⟨hB, hpr⟩⟩

/-- Choosing a table for the promise `(F,Y)`. -/
theorem exists_table (hU : Covered V U) (hA : A ∈ V) (hE : E ∈ V)
    (hv : View A E U v) (hFY : ZFSet.pair F Y ∈ promises V) :
    ∃ T ∈ V, T ⊆ ZFSet.prod (ZFSet.prod A A) {∅} ∧ Serves V U F Y A E T := by
  obtain ⟨hF, hY⟩ := of_pair_mem (trans promises_mem hFY)
  have hd : Definable2 V (Responds V U F Y) :=
    ((pureDelta0_response 2 3 4 5 6 7 8 9 0 1).toDefinable2 (M := V)
      [aleph1In V, ctbl V (points V), finSubsetsIn V (points V), finSubsetsIn V (goods V),
        idealConds V, U, F, Y] (by simp [aleph1In_mem, ctbl_mem points_mem,
        finSubsetsIn_mem points_mem, finSubsetsIn_mem goods_mem, idealConds_mem, hU.mem,
          hF, hY])).of_iff fun _ _ ↦ Iff.rfl
  have hP := idealConds_mem (V := V)
  have hc := ctbl_mem (points_mem (V := V))
  have hu := hU.mem
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable (inter_mem hP hu) hc hd
    fun _ h ↦ exists_response hU hFY (ZFSet.mem_inter.mp h).1
  let R (d : ZFSet.{u}) := ∃ σ ∈ A, ∃ τ ∈ A, d = ZFSet.pair (ZFSet.pair σ τ) ∅ ∧
    ∃ p ∈ U, ZFSet.pair σ p ∈ E ∧ ∃ z ∈ U, ZFSet.pair τ z ∈ E ∧
      ∃ B ∈ ctbl V (points V), ZFSet.pair p B ∈ f ∧ z ∈ B
  let T := ZFSet.sep R (ZFSet.prod (ZFSet.prod A A) {∅})
  have hT : T ∈ V := sep_mem_of_definable (by unfold R; zfdef)
    (prod_mem (prod_mem hA hA) (singleton_mem (empty_mem V)))
  refine ⟨T, hT, ZFSet.sep_subset, fun p hpU hp ↦ ?_⟩
  have hp' := ZFSet.mem_inter.mpr ⟨hp, hpU⟩
  have hb := apply_mem_codomain hff hp'
  have hr := hsel p hp'
  refine ⟨_, hb, hr, hr.1, fun σ hσ hσp τ hτ z hz hτz ↦ ?_⟩
  constructor
  · intro h
    obtain ⟨b, hd⟩ := mem_dom.mp h
    obtain ⟨-, _, -, _, -, he, p', -, h', z', -, h'', B, -, hB, hzB⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).1
    have ep := ((hv.graph _ _).mp h').2.trans ((hv.graph _ _).mp hσp).2.symm
    have ez := ((hv.graph _ _).mp h'').2.trans ((hv.graph _ _).mp hτz).2.symm
    subst p' z'
    rwa [(pair_mem_iff_apply_eq hff hp').mp hB]
  · intro h
    exact mem_dom.mpr ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hσ, hτ⟩, ZFSet.mem_singleton.mpr rfl⟩,
      σ, hσ, τ, hτ, rfl, p, hpU, hσp, z, hz, hτz,
      _, hb, (pair_mem_iff_apply_eq hff hp').mpr rfl, h⟩⟩

end TopologyByExample.Forcing.RandomTrees.IdealChains
