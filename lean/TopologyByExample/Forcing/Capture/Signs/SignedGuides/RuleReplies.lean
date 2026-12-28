/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.RuleVariables

/-!
# Definability of the supplementary request

The current state and ordinal determine the allowed replies. The
uniform formulas leave every code as a variable. Specializing the
fixed data gives the internal relation used in the recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

namespace Rule

open Germ Program TreePoset Levels CaptureFormula

variable {Ω π A r s q w E Q c k Z Y δ J D : ZFSet.{u}}

theorem pledged (S B Ω π C D : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Pledge (ρ S) (ρ B) (ρ Ω) (ρ π) (ρ C) (ρ D) := by
  unfold Pledge CaptureGuides.Requested CaptureGuides.down Requires Large row
  uform [CaptureFormula.Term.value]

theorem coherent (S A Ω π D E Q : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Levels.Coherent (ρ S) (ρ A) (ρ Ω) (ρ π) (ρ D) (ρ E) (ρ Q) := by
  unfold Levels.Coherent Levels.read Levels.Fixed Principal same fixed height array
    CaptureGuides.down Large row atLetter
  uform [Program.left, Program.right, CaptureFormula.Term.value]

theorem standard (S B r A E c : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Standard (ρ S) (ρ B) (ρ r) (ρ A) (ρ E) (ρ c) := by
  unfold Standard Levels.First Chooses same row
  uform [CaptureFormula.Term.value]

theorem witness (S B Ω π r A C D E Q c : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Levels.Witness (ρ S) (ρ B) (ρ Ω) (ρ π) (ρ r) (ρ A) (ρ C)
      (ρ D) (ρ E) (ρ Q) (ρ c) := by
  exact (pledged S B Ω π C D).and ((coherent S A Ω π D E Q).and (standard S B r A E c))

theorem responses (N : Device.{u}) (S B A r s w q δ k Y Z D E Q c H : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Responses V N (ρ S) (ρ B) (ρ A) (ρ r) (ρ s) (ρ w) (ρ q)
      (ρ δ) (ρ k) (ρ Y) (ρ Z) (ρ D) (ρ E) (ρ Q) (ρ c) (ρ H) := by
  unfold Responses Submits
  uform [name, field N]

theorem supplement (N : Device.{u}) :
    Uniform.{u} fun V _ ρ ↦ Supplement V N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6)
      (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12) := by
  unfold Supplement Levels.mark
  uform [CaptureFormula.Term.value, witness, responses N]

theorem supplement_def (N : Device.{u}) (hS : S ∈ V) (hB : B ∈ V) (hΩ : Ω ∈ V)
    (hπ : π ∈ V) (hA : A ∈ V) (hr : r ∈ V) (hs : s ∈ V) (hw : w ∈ V)
    (hq : q ∈ V) (hJ : J ∈ V) : Definable3 V (Supplement V N S B Ω π A r s w q J) := by
  have h := Program.internal (V := V) (supplement N)
  exact fill (fill (fill (fill (fill (fill (fill (fill (fill (fill h hS) hB) hΩ)
    hπ) hA) hr) hs) hw) hq) hJ

end Rule

end TopologyByExample.Forcing.CaptureSmall
