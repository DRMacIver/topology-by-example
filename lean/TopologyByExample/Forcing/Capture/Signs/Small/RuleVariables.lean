/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Prompts

/-!
# Variables in the first-order request formulas

The definition of each request is uniform in the codes. Specialize
a fixed initial list of variables to parameters when using these
definitions in one transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Rule

open Germ Program TreePoset Levels CaptureFormula

variable {Ω π A r s q w E Q c k Z Y δ J D : ZFSet.{u}}

/-- Insert a parameter before the free variables of a formula. -/
def prepend (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (i : ℕ) : ZFSet.{u} :=
  match i with
  | 0 => x
  | n + 1 => ρ n

omit [TransitiveModel V] in
theorem fill {P : (ℕ → ZFSet.{u}) → Prop} (h : DefinablePred V P) (hx : k ∈ V) :
    DefinablePred V fun ρ ↦ P (prepend k ρ) := by
  have he : DefinablePred V fun ρ ↦ ∃ x ∈ V, x = k ∧ P (prepend x ρ) := by
    refine DefinablePred.ex' ((DefinablePred.eq_const hx 0).and ?_)
    exact h.of_iff fun ρ _ ↦ Iff.of_eq (congrArg P (funext fun i ↦ by cases i <;> rfl))
  exact he.of_iff fun _ _ ↦ ⟨fun ⟨_, _, e, hp⟩ ↦ e ▸ hp, fun hp ↦ ⟨k, hx, rfl, hp⟩⟩

theorem name (S B A r s w δ k Y Z E Q c z p : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ NameTask (ρ S) (ρ B) (ρ A) (ρ r) (ρ s) (ρ w) (ρ δ) (ρ k)
      (ρ Y) (ρ Z) (ρ E) (ρ Q) (ρ c) (ρ z) (ρ p) := by
  unfold NameTask Permitted Describes Literal Inside Moving Wanted Tagged Fresh Represents
    Germ.Earlier variableAt fixed same row height array atLetter
  uform [Program.left, Program.right, CaptureFormula.Term.value]

theorem field (N : Device.{u}) (S B A r s q δ Y Z D z p : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ FieldTask N (ρ S) (ρ B) (ρ A) (ρ r) (ρ s) (ρ q) (ρ δ)
      (ρ Y) (ρ Z) (ρ D) (ρ z) (ρ p) := by
  unfold FieldTask Permitted Levels.entry Levels.Spread Describes Numeric Valid
    Device.bounded Device.faint Device.pass input Large row height array atLetter
  uform [Program.left, Program.right, CaptureFormula.Term.value, N.first.use, N.second.use,
    N.third.use]

theorem name_def (hS : S ∈ V) (hB : B ∈ V) (hA : A ∈ V) (hr : r ∈ V)
    (hs : s ∈ V) (hw : w ∈ V) (hδ : δ ∈ V) (hk : k ∈ V) (hY : Y ∈ V) (hZ : Z ∈ V)
    (hE : E ∈ V) (hQ : Q ∈ V) (hc : c ∈ V) :
    Definable2 V (NameTask S B A r s w δ k Y Z E Q c) := by
  have h := Program.internal (V := V) (name 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14)
  exact fill (fill (fill (fill (fill (fill (fill (fill (fill (fill (fill (fill
    (fill h hS) hB) hA) hr) hs) hw) hδ) hk) hY) hZ) hE) hQ) hc

theorem field_def (N : Device.{u}) (hS : S ∈ V) (hB : B ∈ V) (hA : A ∈ V)
    (hr : r ∈ V) (hs : s ∈ V) (hq : q ∈ V) (hδ : δ ∈ V) (hY : Y ∈ V) (hZ : Z ∈ V)
    (hD : D ∈ V) : Definable2 V (FieldTask N S B A r s q δ Y Z D) := by
  have h := Program.internal (V := V) (field N 0 1 2 3 4 5 6 7 8 9 10 11)
  exact fill (fill (fill (fill (fill (fill (fill (fill (fill (fill h hS) hB) hA)
    hr) hs) hq) hδ) hY) hZ) hD

end Rule

end TopologyByExample.Forcing.CaptureSmall
