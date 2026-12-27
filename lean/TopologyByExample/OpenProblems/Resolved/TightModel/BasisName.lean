/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.TreePoset.Stage
public import TopologyByExample.OpenProblems.Resolved.TightModel.ReadRegular
public import TopologyByExample.OpenProblems.Resolved.TightModel.ThinLabels

/-!
# A tree name for the entire family of labelled open sets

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

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open SmallCompact CohenSymmetry

namespace SpaceCase

variable {U U' D' F Z m n w k s v : ZFSet.{u}} {K : Set ZFSet.{u}}

open TreePoset

variable (D : Reading V)

/-- Name for one basic open set. -/
def openName (i : ZFSet.{u}) :=
  ZFSet.pairSep (fun σ t ↦ ∃ a ∈ D.X, σ = check ∅ a ∧ ZFSet.pair t (ZFSet.pair i a) ∈ D.R)
    (checkN D.X) D.T

/-- Each name is in the model. -/
theorem openName_mem (hi : i ∈ V) : openName D i ∈ V := by
  have hx := D.points
  have hr := D.table
  refine pairSep_mem ?_ (checkN_mem hx) D.tree
  zfdef [definable2_check (empty_mem V)]

/-- Definability of the assignment of names. -/
theorem openName_def : Definable2 V fun i y ↦ y = openName D i := by
  have hx := D.points
  have hc := checkN_mem hx
  have hr := D.table
  have ht := D.tree
  have hd : Definable2 V fun i y ↦ ∀ z ∈ V, z ∈ y ↔ ∃ σ ∈ checkN D.X, ∃ t ∈ D.T,
      z = ZFSet.pair σ t ∧ ∃ a ∈ D.X, σ = check ∅ a ∧ ZFSet.pair t (ZFSet.pair i a) ∈ D.R := by
    zfdef [definable2_check (empty_mem V)]
  refine hd.of_iff fun ρ h ↦ ⟨fun he ↦ ZFSet.ext fun z ↦ ?_, ?_⟩
  · rw [openName, ZFSet.mem_pairSep]
    refine ⟨fun hz ↦ (he _ (trans (h 1) hz)).mp hz, fun hz ↦ (he _ ?_).mpr hz⟩
    obtain ⟨_, ha, _, hb, rfl, _⟩ := hz
    exact pair_mem (trans hc ha) (trans ht hb)
  intro he z _
  beta_reduce at he ⊢
  rw [he, openName, ZFSet.mem_pairSep]

/-- Correct evaluation of one name. -/
theorem openName_value (hh : IsGeneric D.poset H) : val H (openName D i) = D.basic H i := by
  have h0 : ∅ ∈ H := hh.one_mem
  ext a
  rw [mem_val, Reading.basic, ZFSet.mem_sep]
  constructor
  · rintro ⟨σ, t, h, ht, rfl⟩
    obtain ⟨_, _, b, hb, rfl, hp⟩ := pair_mem_sep.mp h
    rw [val_check h0]
    exact ⟨hb, _, ht, hp⟩
  rintro ⟨ha, t, ht, hp⟩
  exact ⟨_, t, pair_mem_sep.mpr ⟨mem_checkN.mpr ⟨_, ha, rfl⟩, hh.subset ht,
    _, ha, rfl, hp⟩, ht, val_check h0 _⟩

/-- One internal name for the family, simultaneously for all branches. -/
theorem basis_name : ∃ σ ∈ V, IsName D.T σ ∧ ∀ H, IsGeneric D.poset H → val H σ = D.basis H := by
  obtain ⟨B, hb, he⟩ := replacement_of_definable (openName_def D) D.opens fun i hi ↦
    ⟨_, ⟨openName_mem D (trans D.opens hi), rfl⟩, fun _ h ↦ h.2⟩
  have h0 := b2_empty_mem_souslinTree D.souslin
  refine ⟨_, prod_mem hb (singleton_mem (empty_mem _)), isName_iff.mpr ?_, fun H hh ↦ ?_⟩
  · intro z hz
    obtain ⟨σ, hσ, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp ht
    obtain ⟨_, i, _, rfl⟩ := (he σ).mp hσ
    refine ⟨_, _, rfl, h0, isName_iff.mpr ?_⟩
    intro x hx
    obtain ⟨τ, ht, p, hp, rfl, _⟩ := ZFSet.mem_pairSep.mp hx
    exact ⟨_, _, rfl, hp, isName_checkN h0 ht⟩
  ext U
  rw [mem_val]
  constructor
  · rintro ⟨σ, t, h, _, rfl⟩
    obtain ⟨_, i, hi, rfl⟩ := (he σ).mp (ZFSet.pair_mem_prod.mp h).1
    rw [openName_value D hh]
    exact D.mem_basis hi
  intro hu
  obtain ⟨i, hi, rfl⟩ := D.basis_index hu
  exact ⟨_, ∅, ZFSet.pair_mem_prod.mpr ⟨(he _).mpr
    ⟨openName_mem D (trans D.opens hi), _, hi, rfl⟩, ZFSet.mem_singleton.mpr rfl⟩,
    hh.one_mem, openName_value D hh⟩

/-- The family itself belongs to the branch extension. -/
theorem basis_mem (E : Reading M.carrier) (hh : IsGeneric E.poset H) :
    E.basis H ∈ (M.extend _ hh).carrier := by
  obtain ⟨σ, hm, hn, hv⟩ := basis_name E
  exact ⟨_, hm, hn, hv H hh⟩

end SpaceCase

end TopologyByExample.Forcing.TightIteration
