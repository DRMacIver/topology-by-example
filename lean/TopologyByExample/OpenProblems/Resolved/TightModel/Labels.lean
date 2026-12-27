/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.TreePoset.Stage
public import TopologyByExample.OpenProblems.Resolved.TightModel.BranchChange
public import TopologyByExample.OpenProblems.Resolved.TightModel.ConeTrace

/-!
# Changing the labels of a tree name

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration
open Iterand (checkN mem_checkN checkN_mem isName_checkN)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open TreeTrace SouslinPair

namespace Through

variable {v s w : ZFSet.{u}} {K : Set ZFSet.{u}}

open TreePoset

/-- Replace a relation by its monotone reading through v. -/
def pull (T v X R : ZFSet.{u}) :=
  ZFSet.pairSep (fun t x ↦ ∃ s ∈ T, s ⊆ replacePrefix v t ∧ ZFSet.pair s x ∈ R) T X

/-- This operation is internal. -/
theorem pull_mem (ht : T ∈ V) (hv : v ∈ T) (hx : X ∈ V) (hr : R ∈ V) :
    pull T v X R ∈ V := by
  have hv' := trans ht hv
  refine pairSep_mem ?_ ht hx
  zfdef [Chart.def_subst (V := V)]
  exact fun _ ha _ hb ↦ Chart.subst_mem ha hb

/-- The labels belong to the specified product. -/
theorem sub : pull T v X R ⊆ ZFSet.prod T X := by
  intro z hz
  obtain ⟨_, ht, _, hx, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ht, hx⟩

/-- Positive labels persist at stronger nodes. -/
theorem persistent (ht : t ∈ T) (h : s ⊆ t) (hx : ZFSet.pair s x ∈ pull T v X R) :
    ZFSet.pair t x ∈ pull T v X R := by
  obtain ⟨_, hx, a, ha, has, hp⟩ := pair_mem_sep.mp hx
  exact pair_mem_sep.mpr ⟨ht, hx, _, ha, fun _ h' ↦ mono v h (has h'), hp⟩

/-- Correctness on a pair of branches. -/
theorem Shift.labels (d : Shift T v H K) (hh : ∀ t ∈ H, t ∈ T)
    (hk : ∀ s ∈ K, s ∈ T) (hx : x ∈ X) :
    (∃ t ∈ H, ZFSet.pair t x ∈ pull T v X R) ↔ ∃ s ∈ K, ZFSet.pair s x ∈ R := by
  constructor
  · rintro ⟨t, ht, hp⟩
    obtain ⟨_, _, s, hs, hst, hsr⟩ := pair_mem_sep.mp hp
    exact ⟨s, (d.reads s hs).mpr ⟨_, ht, hst⟩, hsr⟩
  rintro ⟨s, hs, hp⟩
  obtain ⟨t, ht, hst⟩ := (d.reads s (hk _ hs)).mp hs
  exact ⟨_, ht, pair_mem_sep.mpr ⟨hh _ ht, hx, s, hk _ hs, hst, hp⟩⟩

/-- Correctness on sets given by label relations. -/
theorem Shift.trace (d : Shift T v H K) (hh : ∀ t ∈ H, t ∈ T)
    (hk : ∀ s ∈ K, s ∈ T) :
    traceOf X (pull T v X R) H = traceOf X R K := by
  ext x
  rw [mem_trace, mem_trace]
  exact and_congr_right fun hx ↦ d.labels hh hk hx

/-- The name for a set of labels on a branch. -/
def name (T X R : ZFSet.{u}) :=
  ZFSet.pairSep (fun σ t ↦ ∃ x ∈ X, σ = check ∅ x ∧ ZFSet.pair t x ∈ R) (checkN X) T

/-- The name is in the model. -/
theorem name_mem (ht : T ∈ V) (hx : X ∈ V) (hr : R ∈ V) : name T X R ∈ V := by
  refine pairSep_mem ?_ (checkN_mem hx) ht
  zfdef [definable2_check (empty_mem V)]

/-- The name is a tree name. -/
theorem named (h0 : ∅ ∈ T) : IsName T (name T X R) := by
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨σ, hs, t, ht, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨_, _, rfl, ht, isName_checkN h0 hs⟩

/-- Its exact value. -/
theorem value (h0 : ∅ ∈ H) (hh : ∀ t ∈ H, t ∈ T) : val H (name T X R) = traceOf X R H := by
  ext x
  rw [mem_val, mem_trace]
  constructor
  · rintro ⟨σ, t, h, ht, rfl⟩
    obtain ⟨_, _, a, ha, rfl, hp⟩ := pair_mem_sep.mp h
    rw [val_check h0]
    exact ⟨ha, _, ht, hp⟩
  rintro ⟨hx, t, ht, hp⟩
  exact ⟨_, t, pair_mem_sep.mpr ⟨mem_checkN.mpr ⟨_, hx, rfl⟩, hh _ ht, _, hx,
    rfl, hp⟩, ht, val_check h0 _⟩

end Through

end TopologyByExample.Forcing.TightIteration
