/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Schedule
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Task
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The full set of requests

The union of a schedule is consistent since each finite subfamily of
instances appears at one stage. All decision and list requirements hold
of the union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I A C D H f α β γ g b : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

variable {Add : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A consistent internal family meeting every decision and list requirement. -/
structure Complete (V : Set ZFSet.{u}) [TransitiveModel V] (S B Ω π : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (D : ZFSet.{u}) : Prop where
  /-- The family is internal. -/
  mem : D ∈ V
  /-- Consistency. -/
  cons : Consistent S B Ω π P D
  /-- All binary tests are decided. -/
  decide : ∀ α ∈ Ω, ∀ g ∈ B, Decided S B Ω π α g D
  /-- The list requirements have all been addressed. -/
  prepare : ∀ α ∈ Ω, ∀ γ ∈ B, ∀ g ∈ B,
    Prepared V S B (states V S B Ω π P) Ω π α γ g D

/-- Decisions are inherited by larger families. -/
theorem Decided.mono (h : Decided S B Ω π α g C) (hs : C ⊆ D) : Decided S B Ω π α g D := by
  obtain ⟨β, hβ, he, b, hb, hh, ht⟩ := h
  exact ⟨β, hβ, he, b, hb, hs hh, ht⟩

/-- List requirements are inherited by larger families. -/
theorem Prepared.mono (h : Prepared V S B A Ω π α γ g C) (hs : C ⊆ D) :
    Prepared V S B A Ω π α γ g D := by
  obtain ⟨β, hβ, he, b, hb, hh, ht⟩ := h
  refine ⟨β, hβ, he, b, hb, hh, fun hd ↦ ?_⟩
  obtain ⟨k, hk, h', hl⟩ := ht hd
  exact ⟨k, hk, hs h', hl⟩

/-- The union of the states in a schedule. -/
def total (f : ZFSet.{u}) := ZFSet.sUnion (ran f)

namespace Schedule

variable (h : Schedule V A C Add f)
include h

/-- The union consists of requests already present at some countable stage. -/
theorem total_iff {z : ZFSet.{u}} : z ∈ total f ↔ ∃ α ∈ aleph1In V, z ∈ apply f α := by
  rw [total, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨p, hp, hz⟩
    obtain ⟨α, ha⟩ := mem_ran.mp hp
    exact ⟨α, (ZFSet.pair_mem_prod.mp (h.func.1 ha)).1,
      (apply_eq_of_mem (isFunction_of_isFunc h.func) ha).symm ▸ hz⟩
  rintro ⟨α, hα, hz⟩
  exact ⟨_, mem_ran.mpr ⟨α, pair_apply_mem_of_isFunc h.func hα⟩, hz⟩

/-- Inclusion in the union. -/
theorem subset (ha : α ∈ aleph1In V) : apply f α ⊆ total f :=
  fun _ hz ↦ h.total_iff.mpr ⟨α, ha, hz⟩

end Schedule

namespace Context

variable (K : Context V S X B Ω π P I)
include K

/-- Construct the schedule. The decision conclusion records when each test was
handled. -/
theorem complete (hc : C ∈ states V S B Ω π P) (hd : Definable3 V Add) :
    ∃ f, Schedule V (states V S B Ω π P) C Add f ∧ Complete V S B Ω π P (total f) ∧
      ∀ α ∈ Ω, ∀ g ∈ B, ∃ i ∈ aleph1In V, Decided S B Ω π α g (apply f i) := by
  obtain ⟨f, hf, htask⟩ := schedule K.states_mem hc hd (fun _ ↦ K.union_chain) K.tasks
    (fun _ hp _ hi ↦ K.fulfill hp hi)
  have hdid : ∀ α ∈ Ω, ∀ γ ∈ B, ∀ g ∈ B, ∃ i ∈ aleph1In V,
      Decided S B Ω π α g (apply f i) ∧
        Prepared V S B (states V S B Ω π P) Ω π α γ g (apply f i) := by
    intro α hα γ hγ g hg
    obtain ⟨i, hi, α', -, γ', -, g', -, he, h⟩ := htask _
      (ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hγ, hg⟩⟩)
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨i, hi, h⟩
  have hdec : ∀ α ∈ Ω, ∀ g ∈ B, ∃ i ∈ aleph1In V, Decided S B Ω π α g (apply f i) := by
    intro α hα g hg
    obtain ⟨i, hi, h, -⟩ := hdid _ hα _ hg _ hg
    exact ⟨_, hi, h⟩
  refine ⟨f, hf, ⟨sUnion_mem (ran_mem hf.mem), ?_, ?_, ?_⟩, hdec⟩
  · exact consistent_of_cover (f := apply f) ⟨_, omega_subset_aleph1In ZFSet.omega_zero⟩
      (fun _ hx _ hy ↦ hf.comparable hx hy) (fun _ hz ↦ hf.total_iff.mp hz)
        fun _ hi ↦ (K.state_iff.mp (hf.state hi)).2.2
  · intro α hα g hg
    obtain ⟨_, hi, h⟩ := hdec _ hα _ hg
    exact h.mono (hf.subset hi)
  intro α hα γ hγ g hg
  obtain ⟨_, hi, -, h⟩ := hdid _ hα _ hγ _ hg
  exact h.mono (hf.subset hi)

/-- If the proposed addition is countable and consistent with all previous
requests, an addition is included in the next state. -/
theorem accept (hf : Schedule V (states V S B Ω π P) C Add f)
    (hα : α ∈ aleph1In V) (hH : H ∈ V) (hc : IsCountableIn V H)
    (ha : Add α (apply f α) H) (hh : Consistent S B Ω π P (apply f α ∪ H)) :
    ∃ H' ∈ V, Add α (apply f α) H' ∧ H' ⊆ apply f (insert α α) := by
  obtain ⟨hm, ht, -⟩ := K.state_iff.mp (hf.state hα)
  exact hf.chosen α hα H hH ha ⟨_, K.state_iff.mpr ⟨union_mem hm hH,
    isCountableIn_union hm hH ht hc, hh⟩, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩

end Context

end TopologyByExample.Forcing.CaptureGuides
