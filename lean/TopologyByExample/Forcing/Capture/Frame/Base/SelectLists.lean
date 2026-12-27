/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Arrays
public import TopologyByExample.Forcing.Capture.Frame.Base.Simultaneous
public import TopologyByExample.Forcing.Capture.Frame.Base.TestGuide

/-!
# Scheduling the list requirements

A schedule entry consists of two tests, the graph of the width and the
array of questions. A solution supplies a single list and requests that
each unlisted value be required at its coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y D : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
variable {g e d z i l u₀ j t s : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {Γ Δ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}
variable {γ : ZFSet.{u}}

/-- One list task on the schedule. -/
def listTaskOn (V : Set ZFSet.{u}) [TransitiveModel V] (S B D i g : ZFSet.{u}) : Prop :=
  ∃ γ ∈ B, ∃ e ∈ B, i = ZFSet.pair γ e ∧ ∃ L ∈ V, Sized V γ L ∧
    ∀ z ∈ S, Requires S g (Fits e (fun y ↦ Requires S g (row e y) D) L z) D

/-- A list task on the alphabet of natural numbers. -/
abbrev listTask (V : Set ZFSet.{u}) [TransitiveModel V] (S B : ZFSet.{u}) :=
  listTaskOn V S B ZFSet.omega

/-- All list tasks fit in the schedule. -/
theorem list_tasksOn (F : Frame V S X B) (hs : Stored V S B) (hD : D ∈ V) :
    Tasks V (ZFSet.prod B B) (listTaskOn V S B D) := by
  have ht := decision_tasks F hs
  refine ⟨ht.mem, ht.some, ht.size, ?_⟩
  have hB := hs.tests
  have hS := hs.domain
  have hω := omega_mem (M := V)
  have hd : Definable2 V (Sized V) := by
    unfold Sized row
    zfdef [definable_hasInjectionIn (V := V)]
  unfold listTaskOn Fits Requires entry row
  zfdef [hd]

/-- Schedule list tasks for the natural numbers. -/
theorem list_tasks (F : Frame V S X B) (hs : Stored V S B) :
    Tasks V (ZFSet.prod B B) (listTask V S B) :=
  list_tasksOn F hs omega_mem

/-- Install a list request, retaining all the earlier requests, including
the decisions identifying the limits. -/
theorem list_dense (F : Frame V S X B) (hs : Stored V S B)
    (hP : Positive S B P D) (hi : Presents V P I D) (hl : AddsLists M V S B P D)
    (hc : Budget M c) (hγ : Width V c γ) (hb : Bound M b) (he : Matrix S B b e D) :
    Dense S B P (listTaskOn V S B D (ZFSet.pair γ e)) D := by
  intro g _ hg
  obtain ⟨d, hv, hd, hdg, ht, hdec⟩ := decide_all F hs hP hi hg (binary_row F.alg he.test)
  obtain ⟨L, hL, hj⟩ := hl c hc b hb e he _ hd hv ht hdec
  have hf := fits_binary F he.test ht (hs.pairs F.alg hL.mem hL.sub)
  obtain ⟨Δ, hΔ, hh, hfits⟩ := Scheme.combine F.alg hP hd.test hf hj
  obtain ⟨hk, hk', -⟩ := hΔ.code F.alg hP
  have hγB := hs.pairs F.alg hγ.mem hγ.func.1
  refine ⟨_, hΔ.test.test, hk, (hk'.trans hh).trans hdg, _, hγB, _, he.test, rfl, L, hL.mem,
    (sized_iff hγ hL.mem).mpr hL, fun z hz ↦ ?_⟩
  obtain ⟨w, hw, hw'⟩ := (hk'.trans hfits) z hz
  refine ⟨w, hw, fun l hl ha j hj x hx he' ↦ ?_⟩
  rcases hw' l hl ha j hj x hx he' with h | h
  · exact .inl h
  obtain ⟨p, hp, hp'⟩ := ((hk'.trans hh).trans hdec) _
    (F.alg.pair hz (F.alg.pair (F.alg.nat hj) (F.alg.nat hx)))
  exact .inr ⟨p, hp, fun _ h₁ h₂ ↦ (hp' _ h₁ h₂).mpr h⟩

/-- A code whose every row is large transfers all its requirements to the filter. -/
theorem Requires.large {R : ZFSet.{u} → Prop} (h : Requires S g R D)
    (hu : ∀ A ∈ U, A ⊆ D) (hg : ∀ z ∈ S, Large U (row g z)) : Large U R := by
  obtain ⟨z, hz, he⟩ := h
  obtain ⟨A, ha, ha'⟩ := hg z hz
  exact ⟨A, ha, fun l hl ↦ he l (hu A ha hl) (ha' l hl)⟩

/-- All schemes implemented by a filter. -/
def realized (S B U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun g ↦ ∀ z ∈ S, Large U (row g z)) B

/-- Transfer list decisions to the chosen ultrafilter. -/
theorem lists_of_meets (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hP : Positive S B P D) (hi : Presents V P I D) (hl : AddsLists M V S B P D)
    (hu : ∀ A ∈ U, A ⊆ D)
    (hm : Meets S B P (realized S B U) (ZFSet.prod B B) (listTaskOn V S B D) D) :
    Lists M V S B U D := by
  intro c hc b hb e he
  obtain ⟨γ, hc'⟩ := hc.code
  have hγ := hc'.mono hmv
  have hγB := hs.pairs F.alg hγ.mem hγ.func.1
  obtain ⟨g, hg, γ', _, e', _, heq, L, hL, hl', hh⟩ := hm _
    (ZFSet.pair_mem_prod.mpr ⟨hγB, he.test⟩) (list_dense F hs hP hi hl hc hγ hb he)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  have hg' := (ZFSet.mem_sep.mp hg).2
  refine ⟨L, (sized_iff hγ hL).mp hl', fun z hz ↦ ?_⟩
  obtain ⟨A, ha, hf⟩ := (hh z hz).large hu hg'
  exact ⟨A, ha, fun l hl j hj x hx he ↦ (hf l hl j hj x hx he).imp id fun h ↦ h.large hu hg'⟩

/-- Build a guide satisfying all the required list constraints as well as
an arbitrary further family of dense tasks. -/
theorem guide_lists (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hP : Positive S B P) (hi : Presents V P I) (hl : AddsLists M V S B P)
    (hΓ : Scheme S B P Γ) (he : Escapes S Γ) (hΔ : Tasks V J Δ) :
    ∃ U, Guide V S B P Γ U ∧ Lists M V S B U ∧ Meets S B P (realized S B U) J Δ := by
  have ht := list_tasks F hs
  obtain ⟨U, hu, hh⟩ := guide F hs hP hi hΓ he (ht.combine hΔ)
  have h := ht.split (C := realized S B U) (P := P) (S := S) (B := B) hΔ (by
    intro i hi hd
    obtain ⟨g, hg, hi, hh⟩ := hh i hi hd
    exact ⟨g, ZFSet.mem_sep.mpr ⟨hg, hh⟩, hi⟩)
  exact ⟨U, hu, lists_of_meets hmv F hs hP hi hl
    (fun _ ha ↦ ((mem_powersetIn omega_mem).mp (hu.ultra.sub ha)).2) h.1, h.2⟩

/-- A guide on a measurable alphabet meeting every list task. -/
theorem testGuide_lists (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hP : Positive S B P D) (hi : Presents V P I D) (hl : AddsLists M V S B P D)
    (hΓ : Scheme S B P Γ) :
    ∃ U, TestGuide V S B D P Γ U ∧ Lists M V S B U D := by
  obtain ⟨U, hu, hh⟩ := testGuide F hs hP hi hΓ (list_tasksOn F hs (trans hs.tests hP.letters))
  refine ⟨U, hu, lists_of_meets hmv F hs hP hi hl hu.sub ?_⟩
  intro i hi hd
  obtain ⟨g, hg, hi, hh⟩ := hh i hi hd
  exact ⟨g, ZFSet.mem_sep.mpr ⟨hg, hh⟩, hi⟩

end Trace

end TopologyByExample.Forcing.Capture
