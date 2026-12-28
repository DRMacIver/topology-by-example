/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Marks
public import TopologyByExample.Forcing.Capture.Steps.Branch.Panel
public import TopologyByExample.Forcing.Capture.Steps.Branch.TowerTest
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# Uniform decoding of tree slots and guide records

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel
open FormulaMeta (term_powersetIn term_prod term_restrict term_singleton)

namespace Formula

open CaptureFormula
open TreePoset (Uniform)

variable {s t r : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Uniform decoding of a table of projections. -/
theorem decoded (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ decode V (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = decode V (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun V _ ↦ decode V)
      (fun _ _ _ hx _ hy ↦ decode_mem hx hy) ?_
    have hd : Uniform.{u} fun V _ ρ ↦ ∃ i ∈ ZFSet.prod (ρ 1) (ρ 1), ∃ g ∈ powersetIn V natPairs,
        ρ 0 = ZFSet.pair i g ∧ ∀ z ∈ natPairs, z ∈ g ↔ ZFSet.pair i z ∈ ρ 2 := by
      uform [term_prod, term_powersetIn, number_pairs]
    exact hd.of_iff fun _ _ _ _ ↦ ZFSet.mem_pairSep.symm
  exact ⟨fun V _ ρ h ↦ decode_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun V _ y x z ↦ y = decode V x z) h (.var 0) ht.shift hs.shift⟩

/-- The effective system belongs to the model even when supplied an
arbitrary domain or slot. -/
theorem effective_mem {V : Set ZFSet.{u}} [TransitiveModel V] {Ω X : ZFSet.{u}}
    (ho : Ω ∈ V) (hx : X ∈ V) : effective V Ω X ∈ V := by
  unfold effective
  split
  · exact decode_mem ho hx
  exact flat_mem ho

/-- Validation and replacement by the default are uniform. -/
theorem system (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ effective V (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = effective V (ρ 1) (ρ 2) := by
    have hd : Uniform.{u} fun V _ ρ ↦
        (Tall V (ρ 1) (decode V (ρ 1) (ρ 2)) → ρ 0 = decode V (ρ 1) (ρ 2)) ∧
        (¬ Tall V (ρ 1) (decode V (ρ 1) (ρ 2)) → ρ 0 = flat (ρ 1)) := by
      uform [tall, decoded, default_system]
    exact hd.of_iff fun V _ ρ _ ↦ by
      by_cases h : Tall V (ρ 1) (decode V (ρ 1) (ρ 2)) <;> simp [effective, h]
  exact ⟨fun V _ ρ h ↦ effective_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun V _ y x z ↦ y = effective V x z) h (.var 0) ht.shift hs.shift⟩

/-- Reading a guide from a record. -/
theorem guide (ht : Term t) (hs : Term s) (hr : Term r) :
    Term fun V _ ρ ↦ guideAt (t V ρ) (s V ρ) (r V ρ) := term_restrict (hs.value hr) ht

/-- Marked regions are defined uniformly. -/
theorem marked : Uniform.{u} fun _ _ ρ ↦ Marks (ρ 0) (ρ 1) (ρ 2) := by
  unfold Marks Capture.Trace.Large
  uform [Term.value]

/-- The two node requirements on the chosen guide. -/
theorem selects (ht : Term t) (hs : Term s) (hr : Term r)
    {d : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hd : Term d) : Uniform fun V _ ρ ↦ Selects (t V ρ) (s V ρ) (r V ρ) (d V ρ) := by
  unfold Selects
  uform [term_singleton, Term.value, ht, hs, hr, hd, ht.shift, hs.shift, hr.shift, hd.shift,
    ht.shift.shift, hs.shift.shift, hr.shift.shift, hd.shift.shift]

end Formula

end TopologyByExample.Forcing.CaptureBranch
