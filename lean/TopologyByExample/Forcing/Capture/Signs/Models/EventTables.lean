/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.AugmentedFamily
public import TopologyByExample.Forcing.Capture.Signs.Models.CollectArrays
public import TopologyByExample.Forcing.Capture.Signs.Models.LabelColumns

/-!
# Collecting all projections of an event

The same table construction works for pure truth and for arrays of
labels. The input order and the input code determine an entire
array of output codes, one for each earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {S A j f δ : ZFSet.{u}} {K : C.Iter f δ}

/-- The output bound for tables of events. -/
def eventLists (C : Plan M.carrier wide) (δ S : ZFSet.{u}) :=
  arraySpace M.carrier (insert δ δ) (ZFSet.prod C.pairs S)

theorem Iter.eventLists_mem (K : C.Iter f δ) (hs : S ∈ M.carrier) :
    C.eventLists δ S ∈ M.carrier :=
  arraySpace_mem (insert_mem K.mem K.mem) (prod_mem C.pairs_mem hs)

/-- Tables of events computed by a ground formula on the two cuts, the
upper event, the condition and the argument. -/
def EventTable (_K : C.Iter f δ) (S : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (T : ZFSet.{u}) :=
  ∀ j ∈ insert δ δ, ∀ A ∈ C.eventSpace S,
    let E := apply T (ZFSet.pair j A)
    E ∈ C.eventLists δ S ∧
      ∀ i ∈ insert δ δ, apply E i = ZFSet.pairSep (R i j A) (C.augmentedP i) S

/-- One internal table implements the formula. -/
theorem Iter.eventTable (K : C.Iter f δ) (hs : S ∈ M.carrier)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Def5 M.carrier R) : ∃ T ∈ M.carrier, EventTable K S R T := by
  have hd := insert_mem K.mem K.mem
  have he := C.eventSpace_mem hs
  have h : Definable3 M.carrier fun d i w ↦ ∃ j ∈ insert δ δ, ∃ A ∈ C.eventSpace S,
      d = ZFSet.pair j A ∧ ∃ p ∈ C.augmentedP i, ∃ u ∈ S, w = ZFSet.pair p u ∧ R i j A p u := by
    bookdef [C.augmentedP_def, C.augmentedP_internal, hr]
  obtain ⟨T, ht, hT⟩ := collect_arrays (prod_mem hd he) hd (prod_mem C.pairs_mem hs) h
  refine ⟨T, ht, fun j hj A ha ↦ ?_⟩
  obtain ⟨hw, hW⟩ := hT _ (ZFSet.pair_mem_prod.mpr ⟨hj, ha⟩)
  refine ⟨hw, fun i hi ↦ ZFSet.ext fun w ↦ (hW i hi w).trans ?_⟩
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨-, _, _, _, _, e, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact h
  intro h
  refine ⟨?_, j, hj, A, ha, rfl, h⟩
  obtain ⟨p, hp, u, hu, rfl, -⟩ := h
  exact ZFSet.pair_mem_prod.mpr ⟨(K.cutAt hi).sub_pairs hp, hu⟩

/-- A single table of projections of scalar events. -/
theorem Iter.scalarTable (K : C.Iter f δ) (hs : S ∈ M.carrier) :
    ∃ T ∈ M.carrier, EventTable K S (C.CanMatch f) T :=
  K.eventTable hs (C.canMatch_def K.book)

end TopologyByExample.Forcing.CaptureIteration.Plan
