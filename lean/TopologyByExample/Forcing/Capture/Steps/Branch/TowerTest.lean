/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.SetFormula
public import TopologyByExample.Forcing.Capture.Steps.Branch.Terms

/-!
# Uniform tests for a system of levels and the countable chain condition

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

namespace Formula

open CaptureFormula
open TreePoset (Uniform)

variable {s t r : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

open CaptureGuides

/-- The projection term. -/
theorem lower (ht : Term t) (hs : Term s) (hr : Term r)
    {u' : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hu : Term u') :
    Term fun V _ ρ ↦ down (t V ρ) (s V ρ) (r V ρ) (u' V ρ) :=
  (ht.value (hs.pair hr)).value hu

/-- Recognizing one region. -/
theorem region : Uniform.{u} fun _ _ ρ ↦ Region (ρ 0) (ρ 1) (ρ 2) := by
  unfold Region From
  uform [lower]

/-- The set of conditions is a uniform term. -/
theorem conditions (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ regions V (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = regions V (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun V _ ↦ regions V)
      (fun _ _ _ hx _ hy ↦ regions_mem hx hy) ?_
    have hd : Uniform.{u} fun _ _ ρ ↦ ρ 0 ⊆ nodes (ρ 1) ∧ Region (ρ 1) (ρ 2) (ρ 0) := by
      unfold nodes
      uform [FormulaMeta.term_prod, region]
    exact hd.of_iff fun _ _ _ h ↦ ((mem_regions (h 1)).trans (and_iff_right (h 0))).symm
  exact ⟨fun V _ ρ h ↦ regions_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun V _ y x z ↦ y = regions V x z) h (.var 0) ht.shift hs.shift⟩

/-- Chain condition for a family ordered by inclusion. -/
def Thin (V : Set ZFSet.{u}) (P : ZFSet.{u}) : Prop :=
  ForcingPoset.InclusionCCC V P

/-- The chain condition is first-order. -/
theorem thin : Uniform.{u} fun V _ ρ ↦ Thin V (ρ 0) :=
  ForcingPoset.uniform_inclusionCCC

/-- Equivalence with the forcing definition. -/
theorem thin_iff {V : Set ZFSet.{u}} [TransitiveModel V] {Ω π : ZFSet.{u}}
    (L : Levels V Ω π) : Thin V (regions V Ω π) ↔ HasCCC V (order L) :=
  ForcingPoset.inclusionCCC_iff fun _ _ hp hq ↦ (le_order L).trans
    ⟨fun h ↦ h.2.2, fun h ↦ ⟨hp, hq, h⟩⟩

/-- The algebraic laws for the projection maps. -/
def Laws (Ω π : ZFSet.{u}) : Prop :=
  (∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β →
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (apply π (ZFSet.pair β α))) ∧
  (∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β →
    ∀ k ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, down π β α l = k) ∧
  (∀ β ∈ Ω, ∀ l ∈ ZFSet.omega, down π β β l = l) ∧
  (∀ γ ∈ Ω, ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β → β ⊆ γ →
    ∀ l ∈ ZFSet.omega, down π β α (down π γ β l) = down π γ α l)

/-- The order laws are uniform. -/
theorem laws : Uniform.{u} fun _ _ ρ ↦ Laws (ρ 0) (ρ 1) := by
  unfold Laws
  uform [lower, Term.value]

/-- The full test for a tree system. -/
theorem tall : Uniform.{u} fun V _ ρ ↦ Tall V (ρ 0) (ρ 1) := by
  have hd : Uniform.{u} fun V _ ρ ↦ ρ 0 = aleph1In V ∧ Laws (ρ 0) (ρ 1) ∧
      Thin V (regions V (ρ 0) (ρ 1)) := by uform [laws, thin, conditions]
  refine hd.of_iff fun V _ ρ h ↦ ?_
  constructor
  · rintro ⟨ho, ⟨hf, hu, hr, hc⟩, ht⟩
    have L : Levels V (ρ 0) (ρ 1) := ⟨.inl ho, h 1, hf, hu, hr, hc⟩
    exact ⟨L, ho, (thin_iff L).mp ht⟩
  intro H
  have L := H.levels
  exact ⟨H.height, ⟨L.func, L.onto, L.refl, L.comp⟩, (thin_iff L).mpr H.ccc⟩

end Formula

end TopologyByExample.Forcing.CaptureBranch
