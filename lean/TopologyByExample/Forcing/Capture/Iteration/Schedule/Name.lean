/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Catalog
public import TopologyByExample.Forcing.TreePoset.Stage

/-!
# Schedule names from columns of conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

open TreePoset (checkN mem_checkN checkN_mem isName_checkN)

/-- Convert a code to a name by ignoring all conditions outside the prefix. -/
def slotName (C : Plan V) (T j a : ZFSet.{u}) :=
  ZFSet.pairSep (fun u p ↦ ∃ t ∈ T, u = check ∅ t ∧ p ∈ apply a t) (checkN T) (C.pool j)

/-- No validity assumption on the code is needed to obtain a name. -/
theorem slotName_isName (C : Plan V) (T j a : ZFSet.{u}) :
    IsName (C.pool j) (C.slotName T j a) := by
  apply isName_iff.mpr
  intro z hz
  obtain ⟨u, hu, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨u, p, rfl, hp, isName_checkN (mem_pool.mpr (C.empty_valid j)) hu⟩

/-- Schedule names belong to the model. -/
theorem slotName_mem (C : Plan V) (hT : T ∈ V) (hj : j ∈ V) (ha : a ∈ V) :
    C.slotName T j a ∈ V := by
  have he := definable2_check (empty_mem V)
  exact pairSep_mem (by zfdef [he, apply_def (V := V), apply_internal (V := V)])
    (checkN_mem hT) (C.pool_mem hj)

/-- The operation producing schedule names is definable. -/
theorem slotName_def (C : Plan V) (hT : T ∈ V) :
    Definable3 V (fun u j a ↦ u = C.slotName T j a) := by
  have hc := checkN_mem hT
  have he := definable2_check (empty_mem V)
  have h : Definable3 V (fun d j a ↦ ∀ z ∈ V, z ∈ d ↔ ∃ u ∈ checkN T, ∃ p ∈ C.pool j,
      z = ZFSet.pair u p ∧ ∃ t ∈ T, u = check ∅ t ∧ p ∈ apply a t) := by
    zfdef [C.pool_def, C.pool_internal, he, apply_def (V := V), apply_internal (V := V)]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = C.slotName T (ρ 1) (ρ 2)
  rw [internal_ext (hρ 0) (C.slotName_mem hT (hρ 1) (hρ 2))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_pairSep.symm

/-- Evaluating a name at the given prefix decodes the corresponding columns. -/
theorem slotName_val (C : Plan V) (T j a : ZFSet.{u}) {G : Set ZFSet.{u}} (h₀ : ∅ ∈ G) :
    val (C.project j G) (C.slotName T j a) = decoded T a (C.project j G) := by
  have h₀' : (∅ : ZFSet.{u}) ∈ C.project j G := ⟨mem_pool.mpr (C.empty_valid j), h₀⟩
  ext t
  rw [mem_val, mem_decoded]
  constructor
  · rintro ⟨u, p, hp, hg, rfl⟩
    obtain ⟨-, -, t, ht, rfl, h⟩ := pair_mem_pairSep.mp hp
    rw [val_check h₀']
    exact ⟨ht, p, hg, h⟩
  · rintro ⟨ht, p, hg, h⟩
    exact ⟨_, p, pair_mem_pairSep.mpr
      ⟨mem_checkN.mpr ⟨t, ht, rfl⟩, hg.1, t, ht, rfl, h⟩, hg, val_check h₀' t⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration
