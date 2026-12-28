/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.RuleTerms
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.SignedGuide

/-!
# Reading the sign requirements by a single formula

The numerical programs give a uniform formula for acceptance of a
row of signs, including the verification of the hypotheses. Its
meaning is independent of the transitive model.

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

variable {A r s q w E Q c k Z Y δ J D : ZFSet.{u}}

variable {N : Device.{u}}

/-- Check the table for every earlier basis in an earlier permitted pool. -/
def Grading (N : Device.{u}) (S B r q δ Y Z : ZFSet.{u}) :=
  ∀ W ∈ B, Permitted r δ Y W → ∀ v ∈ B, apply r v ∈ δ → Check.BasisAt S B W v →
    ∀ e ∈ B, apply r e ∈ δ → ∀ t ∈ S, N.accepts q e t v Z

theorem grading_iff (hn : N.Correct q) :
    Grading N S B r q δ Y Z ↔ Diagram.Approved S B (early B r δ) Y Z := by
  constructor
  · intro h W hw hω hy v hv hh e he t ht
    exact (hn.accepts _ _ _ _).mp
      (h W (early_sub hw) ⟨(mem_early.mp hw).2, hω, hy⟩ _ (early_sub hv) (mem_early.mp hv).2
        (Check.basis_iff.mpr hh) _ (early_sub he) (mem_early.mp he).2 _ ht)
  intro h W hw hp v hv hv' hh e he he' t ht
  exact (hn.accepts _ _ _ _).mpr (h W (mem_early.mpr ⟨hw, hp.1⟩) hp.2.1 hp.2.2
    _ (mem_early.mpr ⟨hv, hv'⟩) (Check.basis_iff.mp hh) _ (mem_early.mpr ⟨he, he'⟩) _ ht)

/-- A row whose hypotheses hold must be honoured. -/
def Required (N : Device.{u}) (S B A r s w q J D E Q c δ : ZFSet.{u}) :=
  ∀ k ∈ S, ∀ Z ∈ B, ∀ Y, apply J δ = mark k Y Z → ZFSet.omega ⊆ Y →
    Grading N S B r q δ Y Z → Honours N S B A r s w q δ k Y Z D E Q c

theorem required_iff (hn : N.Correct q) :
    Required N S B A r s w q J D E Q c δ ↔ AtRow N S B A r s w q J D E Q c δ := by
  simp only [Required, AtRow, grading_iff hn]

theorem grading (N : Device.{u}) (S B r q δ Y Z : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Grading N (ρ S) (ρ B) (ρ r) (ρ q) (ρ δ) (ρ Y) (ρ Z) := by
  unfold Grading Permitted Check.BasisAt atLetter Device.accepts input
  uform [arrays, Program.left, Program.right, CaptureFormula.Term.value, N.fourth.use]

theorem honours (N : Device.{u}) (S B A r s w q δ k Y Z D E Q c : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Honours N (ρ S) (ρ B) (ρ A) (ρ r) (ρ s) (ρ w) (ρ q)
      (ρ δ) (ρ k) (ρ Y) (ρ Z) (ρ D) (ρ E) (ρ Q) (ρ c) := by
  unfold Honours Permitted Literal Inside Moving Wanted Tagged Fresh Represents Germ.Earlier
    variableAt fixed same Levels.Spread Numeric Valid Device.bounded Device.faint Device.pass
    input Large row height Levels.array atLetter
  uform [Program.left, Program.right, CaptureFormula.Term.value, N.first.use, N.second.use,
    N.third.use]

theorem required (N : Device.{u}) (S B A r s w q J D E Q c δ : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Required N (ρ S) (ρ B) (ρ A) (ρ r) (ρ s) (ρ w) (ρ q)
      (ρ J) (ρ D) (ρ E) (ρ Q) (ρ c) (ρ δ) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∀ k ∈ ρ S, ∀ Z ∈ ρ B, ∀ Y ∈ V,
      apply (ρ J) (ρ δ) = mark k Y Z → ZFSet.omega ⊆ Y →
      Grading N (ρ S) (ρ B) (ρ r) (ρ q) (ρ δ) Y Z →
      Honours N (ρ S) (ρ B) (ρ A) (ρ r) (ρ s) (ρ w) (ρ q) (ρ δ) k Y Z (ρ D) (ρ E) (ρ Q) (ρ c) := by
    unfold mark
    uform [CaptureFormula.Term.value, grading N, honours N]
  refine h.of_iff fun V _ ρ hρ ↦ ⟨?_, fun he _ hk _ hz _ _ ↦ he _ hk _ hz _⟩
  intro he k hk Z hz Y h
  have hm := apply_mem (hρ J) (hρ δ)
  rw [h] at hm
  apply he k hk Z hz Y _ h
  simpa only [mark, unpack_pair] using (CaptureFrame.unpack_mem (CaptureFrame.unpack_mem hm).2).1

end Rule

end TopologyByExample.Forcing.CaptureSmall
