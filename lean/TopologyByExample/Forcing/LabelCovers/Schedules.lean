/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Formula
public import TopologyByExample.Forcing.LabelCovers.Copy
public import TopologyByExample.Forcing.MixedIteration.NamedBook

/-!
# Scheduling orders with the label tests

We use the version of bookkeeping which tests downward absoluteness solely between models.
The test is independent of the auxiliary witness, so the empty set always suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open FSBook

/-- The uniform formula expressed with a separate condition for bounded antichains. Only
assignments in the given model need to be tested for preservation of the labels. -/
def Criterion (φ : ZFFormula) (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  BoundedPreorder V (ρ 2) (ρ 1) ∧ ((∀ i, ρ i ∈ V) → Realize V φ ρ)

theorem pure_criterion (φ : ZFFormula) : PureFormula.{u} (Criterion φ) := by
  have hr : PureFormula.{u} (fun V ρ ↦ Realize V φ ρ) :=
    ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  exact ((pureFormula_boundedPreorder' 1 2).and hr).of_iff fun _ _ _ hρ ↦
    and_congr_right fun _ ↦ (imp_iff_right hρ).symm

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {φ : ZFFormula}
  {O B H R : ZFSet.{u}}

/-- The preservation formula works with all assignments in transitive models. -/
def ExpressesTest (φ : ZFFormula) : Prop :=
  ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
    (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ Test V ρ)

theorem exists_test : ∃ φ, ExpressesTest.{u} φ := uniform_test

theorem Criterion.down {ρ : ℕ → ZFSet.{u}} (h : Criterion φ W ρ)
    (hφ : ExpressesTest.{u} φ) (hs : V ⊆ W) : Criterion φ V ρ := by
  refine ⟨h.1.anti hs, fun hρ ↦ (hφ V ρ hρ).mpr ?_⟩
  have hw := fun i ↦ hs (hρ i)
  have ht := (hφ W ρ hw).mp (h.2 hw)
  intro B hB H hH he
  exact (ht B (hs hB) H (hs hH) he).down hs (hρ 2) hB

theorem Criterion.mk (hφ : ExpressesTest.{u} φ) (hb : BoundedPreorder V O R)
    (h : Preserves V O R B H) (Y : ZFSet.{u}) :
    Criterion φ V (envCons Y (env R O (ZFSet.pair B H))) := by
  refine ⟨hb, fun hρ ↦ (hφ V _ hρ).mpr ?_⟩
  intro B' _ H' _ he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair B' H' = ZFSet.pair B H from he)
  exact h

theorem criterion_iff (hφ : ExpressesTest.{u} φ)
    (hO : O ∈ V) (hR : R ∈ V) (hB : B ∈ V) (hH : H ∈ V) :
    SomeSet (Criterion φ) V (env R O (ZFSet.pair B H)) ↔
      BoundedPreorder V O R ∧ Preserves V O R B H := by
  constructor
  · rintro ⟨Y, hY, h⟩
    have hρ : ∀ i, envCons Y (env R O (ZFSet.pair B H)) i ∈ V
      | 0 => hY
      | 1 => hR
      | 2 => hO
      | _ + 3 => pair_mem hB hH
    exact ⟨h.1, (hφ V _ hρ).mp (h.2 hρ) B hB H hH rfl⟩
  · exact fun ⟨hb, h⟩ ↦ ⟨∅, empty_mem _, Criterion.mk hφ hb h _⟩

end TopologyByExample.Forcing.LabelCovers
