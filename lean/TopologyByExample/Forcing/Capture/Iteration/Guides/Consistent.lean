/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Levels
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Expressions
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Finite intersections of requests on different levels

A step is a pair of a level and a test code. An instance of a step adds a
choice of parameter. To check a finite family we pull these requests back
to any common higher level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

/-- The level of an instance. -/
def level (z : ZFSet.{u}) := (unpack (unpack z).1).1

/-- Interpretation of an instance at a higher level. -/
def holds (π β z l : ZFSet.{u}) : Prop :=
  row (unpack (unpack z).1).2 (unpack z).2 (down π β (level z) l)

/-- A step with a fixed parameter is an instance. -/
def inst (α g z : ZFSet.{u}) := ZFSet.pair (ZFSet.pair α g) z

/-- Recover the original level. -/
@[simp] theorem level_inst : level (inst α g z) = α := by simp [level, inst]

/-- The request at a parameter is a pullback. -/
@[simp] theorem holds_inst : holds π β (inst α g z) l ↔ row g z (down π β α l) := by
  simp [holds, level, inst]

/-- Consistency of a family of steps. -/
structure Consistent (S B Ω π : ZFSet.{u}) (P : (ZFSet.{u} → Prop) → Prop)
    (C : ZFSet.{u}) : Prop where
  /-- The steps are well formed. -/
  sub : C ⊆ ZFSet.prod Ω B
  /-- Every finite set of instances is jointly positive at each common higher level. -/
  joint : ∀ t : Set ZFSet.{u}, t.Finite → (∀ z ∈ t, z ∈ ZFSet.prod C S) →
    ∀ β ∈ Ω, (∀ z ∈ t, level z ⊆ β) → P (fun l ↦ ∀ z ∈ t, holds π β z l)

namespace Consistent

variable {D : ZFSet.{u}} (h : Consistent S B Ω π P C)
include h

/-- Each individual step has its advertised type. -/
theorem step (hc : ZFSet.pair α g ∈ C) : α ∈ Ω ∧ g ∈ B :=
  ZFSet.pair_mem_prod.mp (h.sub hc)

/-- Destructure any instance. -/
theorem cases (hz : z ∈ ZFSet.prod C S) :
    ∃ α ∈ Ω, ∃ g ∈ B, ZFSet.pair α g ∈ C ∧ ∃ u ∈ S, z = inst α g u := by
  obtain ⟨x, hx, u, hu, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨α, hα, g, hg, rfl⟩ := ZFSet.mem_prod.mp (h.sub hx)
  exact ⟨α, hα, g, hg, hx, u, hu, rfl⟩

/-- Consistency is inherited by subfamilies. -/
theorem subset (hd : D ⊆ C) : Consistent S B Ω π P D where
  sub _ hx := h.sub (hd hx)
  joint t ht ha := h.joint t ht fun z hz ↦ by
    obtain ⟨x, hx, u, hu, rfl⟩ := ZFSet.mem_prod.mp (ha z hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hd hx, hu⟩

end Consistent

/-- A finite set of instances is covered by a member of an increasing family. -/
theorem finite_at_stage {A : ZFSet.{u}} {f : ZFSet.{u} → ZFSet.{u}}
    (hne : ∃ i, i ∈ A) (hlo : ∀ i ∈ A, ∀ j ∈ A, f i ⊆ f j ∨ f j ⊆ f i)
    (hcov : ∀ p ∈ C, ∃ i ∈ A, p ∈ f i) {t : Set ZFSet.{u}} (ht : t.Finite)
    (ha : ∀ z ∈ t, z ∈ ZFSet.prod C S) :
    ∃ i ∈ A, ∀ z ∈ t, z ∈ ZFSet.prod (f i) S := by
  induction t, ht using Set.Finite.induction_on with
  | empty =>
    obtain ⟨i, hi⟩ := hne
    exact ⟨i, hi, by simp⟩
  | @insert z t _ _ ih =>
    obtain ⟨i, hi, hh⟩ := ih fun x hx ↦ ha x (Set.mem_insert_of_mem _ hx)
    obtain ⟨p, hp, u, hu, rfl⟩ := ZFSet.mem_prod.mp (ha z (Set.mem_insert _ _))
    obtain ⟨j, hj, hp⟩ := hcov p hp
    rcases hlo i hi j hj with h | h
    · refine ⟨j, hj, ?_⟩
      rintro x (rfl | hx)
      · exact ZFSet.pair_mem_prod.mpr ⟨hp, hu⟩
      obtain ⟨q, hq, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hh x hx)
      exact ZFSet.pair_mem_prod.mpr ⟨h hq, hv⟩
    refine ⟨i, hi, ?_⟩
    rintro x (rfl | hx)
    · exact ZFSet.pair_mem_prod.mpr ⟨h hp, hu⟩
    exact hh _ hx

/-- Upper bounds of chains are consistent. -/
theorem consistent_of_cover {A : ZFSet.{u}} {f : ZFSet.{u} → ZFSet.{u}}
    (hne : ∃ i, i ∈ A) (hlo : ∀ i ∈ A, ∀ j ∈ A, f i ⊆ f j ∨ f j ⊆ f i)
    (hcov : ∀ p ∈ C, ∃ i ∈ A, p ∈ f i)
    (hf : ∀ i ∈ A, Consistent S B Ω π P (f i)) : Consistent S B Ω π P C where
  sub p hp := by
    obtain ⟨i, hi, hh⟩ := hcov p hp
    exact (hf i hi).sub hh
  joint t ht ha := by
    obtain ⟨i, hi, hh⟩ := finite_at_stage hne hlo hcov ht ha
    exact (hf i hi).joint t ht hh

/-- All the requests in a family belong to the indicated filters. -/
def Contains (S D C : ZFSet.{u}) : Prop :=
  ∀ α g, ZFSet.pair α g ∈ C → ∀ u ∈ S, Large (apply D α) (row g u)

/-- A family of coherent, measurable ultrafilters on the levels. -/
structure Family (V : Set ZFSet.{u}) [TransitiveModel V] (S B Ω π : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (D : ZFSet.{u}) : Prop where
  /-- The graph belongs to the model. -/
  mem : D ∈ V
  /-- A filter is assigned to each level. -/
  func : ZFSet.IsFunc Ω (powersetIn V (powersetIn V ZFSet.omega)) D
  /-- Each value is an ultrafilter. -/
  ultra : ∀ α ∈ Ω, Ultra V (apply D α)
  /-- Filter members are positive. -/
  positive : ∀ α ∈ Ω, ∀ A ∈ apply D α, P fun l ↦ l ∈ A
  /-- Pulling back filter sets gives filter sets on higher levels. -/
  pull : ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β → ∀ A ∈ apply D α,
    Large (apply D β) fun l ↦ down π β α l ∈ A
  /-- Limits of measurable predicates are measurable. -/
  limits : ∀ α ∈ Ω, Measurable S B (apply D α)

/-- All levels have the uniform list property. -/
def HasLists (M : Set ZFSet.{u}) [TransitiveModel M] (V : Set ZFSet.{u})
    (S B Ω D : ZFSet.{u}) : Prop :=
  ∀ α ∈ Ω, Lists M V S B (apply D α)

end TopologyByExample.Forcing.CaptureGuides
