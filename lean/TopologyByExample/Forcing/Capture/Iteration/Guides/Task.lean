/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.SelectLists
public import TopologyByExample.Forcing.Capture.Iteration.Guides.State

/-!
# Scheduling the decisions and lists

A task specifies a level, a test and a width. The decision of the test is
required in all cases. A list is required whenever it can be imposed on
an arbitrary state bounded by the common level.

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

open CaptureVertices

/-- A test at level `β` reads the test at level `α`. -/
def Pull (S π β α g b : ZFSet.{u}) : Prop :=
  ∀ z ∈ S, ∀ l ∈ ZFSet.omega, row b z l ↔ row g z (down π β α l)

/-- All the instances are decided by a single step at a higher level. -/
def Decides (S π β α g b : ZFSet.{u}) : Prop :=
  ∀ z ∈ S, Requires S b (fun l ↦ row g z (down π β α l)) ∨
    Requires S b (fun l ↦ ¬ row g z (down π β α l))

/-- The requested decision occurs somewhere in this state. -/
def Decided (S B Ω π α g C : ZFSet.{u}) : Prop :=
  ∃ β ∈ Ω, α ⊆ β ∧ ∃ b ∈ B, ZFSet.pair β b ∈ C ∧ Decides S π β α g b

/-- The state contains a witness solving a list task. -/
def ListedAt (V : Set ZFSet.{u}) [TransitiveModel V] (S B β i C : ZFSet.{u}) : Prop :=
  ∃ b ∈ B, ZFSet.pair β b ∈ C ∧ listTask V S B i b

/-- Each state bounded by `β` can be extended to accommodate the given list. -/
def CanList (V : Set ZFSet.{u}) [TransitiveModel V] (S B A β i : ZFSet.{u}) : Prop :=
  ∀ C ∈ A, (∀ α ∈ dom C, α ⊆ β) → ∃ D ∈ A, C ⊆ D ∧ ListedAt V S B β i D

/-- The list task is satisfied if, after pulling back the test to a higher level,
the requested list is provided whenever dense. -/
def Prepared (V : Set ZFSet.{u}) [TransitiveModel V] (S B A Ω π α γ g C : ZFSet.{u}) : Prop :=
  ∃ β ∈ Ω, α ⊆ β ∧ ∃ b ∈ B, Pull S π β α g b ∧
    (CanList V S B A β (ZFSet.pair γ b) → ListedAt V S B β (ZFSet.pair γ b) C)

/-- One item on the schedule. -/
def Task (V : Set ZFSet.{u}) [TransitiveModel V] (S B A Ω π j C : ZFSet.{u}) : Prop :=
  ∃ α ∈ Ω, ∃ γ ∈ B, ∃ g ∈ B, j = ZFSet.pair α (ZFSet.pair γ g) ∧
    Decided S B Ω π α g C ∧ Prepared V S B A Ω π α γ g C

namespace Context

variable (K : Context V S X B Ω π P I) {j i : ZFSet.{u}}
include K

/-- Every dense list task can be imposed on states. -/
theorem canList (hβ : β ∈ Ω) (hd : Dense S B P (listTask V S B i)) :
    CanList V S B (states V S B Ω π P) β i := by
  intro C hc he
  obtain ⟨g, hg, hv, hh⟩ := K.cover hc hβ he
  obtain ⟨b, hb, hb', hr, ht⟩ := hd _ hg hv
  exact ⟨_, K.add hc hβ hb hb' (hh.refine hr), fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
    b, hb, ZFSet.mem_insert _ _, ht⟩

/-- All items on the schedule can be enumerated in `ω₁` steps. -/
theorem tasks : Tasks V (ZFSet.prod Ω (ZFSet.prod B B))
    (Task V S B (states V S B Ω π P) Ω π) := by
  have hΩ := K.levels.indices
  have hS := K.stored.domain
  have hB := K.stored.tests
  have hπ := K.levels.mem
  have hA := K.states_mem
  have hω := omega_mem (M := V)
  have ht := list_tasks K.frame K.stored
  obtain ⟨x, hx⟩ := ht.some
  refine ⟨prod_mem hΩ ht.mem, ⟨_, ZFSet.pair_mem_prod.mpr ⟨K.levels.zero, hx⟩⟩,
    hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      hΩ ht.mem (hasInjectionIn_of_subset hΩ K.levels.small) ht.size, ?_⟩
  have hD : Definable3 V (ListedAt V S B) := by unfold ListedAt; zfdef [ht.defn]
  have hL : Definable2 V (CanList V S B (states V S B Ω π P)) := by
    unfold CanList
    zfdef [hD]
  unfold Task Decided Prepared Pull Decides Requires row down
  zfdef [hL, hD, def_app (V := V), app_mem (V := V)]

/-- Decide all instances of a task at a common higher level. -/
theorem decide (hc : C ∈ states V S B Ω π P) (hα : α ∈ Ω) (hg : g ∈ B) :
    ∃ β ∈ Ω, α ⊆ β ∧ ∃ d ∈ B, Pull S π β α g d ∧
      ∃ D ∈ states V S B Ω π P, C ⊆ D ∧ (∀ i ∈ dom D, i ⊆ β) ∧ Decided S B Ω π α g D := by
  obtain ⟨β, hβ, he, b, -, hb, hh⟩ := K.raise hc hα
  obtain ⟨d, hd, hd'⟩ := K.levels.code K.frame K.stored hβ hα he hg
  obtain ⟨k, hk, hv, hr, hdec⟩ :=
    decisions_together K.frame K.stored K.positive K.presents hb hd
  have hk' := hh.refine hr
  refine ⟨β, hβ, he, d, hd, hd', _, K.add hc hβ hk hv hk',
    fun _ h ↦ ZFSet.mem_insert_of_mem _ h, ?_, β, hβ, he, k, hk, ZFSet.mem_insert _ _, ?_⟩
  · intro i hi
    obtain ⟨x, hx⟩ := mem_dom.mp hi
    exact (hk'.insert K.levels hβ i x hx).1
  intro z hz
  rcases hdec _ hz with ⟨u, hu, h⟩ | ⟨u, hu, h⟩
  · exact .inl ⟨u, hu, fun l hl ha ↦ (hd' z hz l hl).mp (h l hl ha)⟩
  exact .inr ⟨u, hu, fun l hl ha ↦ mt (hd' z hz l hl).mpr (h l hl ha)⟩

/-- The task is dense from any starting state. -/
theorem fulfill (hc : C ∈ states V S B Ω π P) (hj : j ∈ ZFSet.prod Ω (ZFSet.prod B B)) :
    ∃ D ∈ states V S B Ω π P, C ⊆ D ∧ Task V S B (states V S B Ω π P) Ω π j D := by
  obtain ⟨α, hα, x, hx, rfl⟩ := ZFSet.mem_prod.mp hj
  obtain ⟨γ, hγ, g, hg, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨β, hβ, he, d, hd, ht, D, hD, hCD, hh, ha⟩ := K.decide hc hα hg
  by_cases h : CanList V S B (states V S B Ω π P) β (ZFSet.pair γ d)
  · obtain ⟨E, hE, hDE, hl⟩ := h D hD hh
    obtain ⟨i, hi, hi', b, hb, hbi, hb'⟩ := ha
    exact ⟨_, hE, fun _ h ↦ hDE (hCD h), α, hα, γ, hγ, g, hg, rfl,
      ⟨i, hi, hi', b, hb, hDE hbi, hb'⟩, β, hβ, he, d, hd, ht, fun _ ↦ hl⟩
  exact ⟨_, hD, hCD, α, hα, γ, hγ, g, hg, rfl, ha, β, hβ, he, d, hd, ht, fun h' ↦ (h h').elim⟩

end Context

end TopologyByExample.Forcing.CaptureGuides
