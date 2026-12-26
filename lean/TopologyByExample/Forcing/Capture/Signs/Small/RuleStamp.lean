/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Stamp
import TopologyByExample.Forcing.FormulaMeta.Combinators

/-!
# Reading a guide certificate

The formula checks every part of the certificate, including the
entries in its two tables of comparisons. The graph of ultrafilters
has one additional entry holding the certificate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open FormulaMeta (term_prod term_ran term_restrict)

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Rule

open Germ Program TreePoset Levels CaptureFormula

variable {Ω π A r s q w E Q c k Z Y δ J D : ZFSet.{u}}

variable {N : Device.{u}} {U b T R : ZFSet.{u}}

theorem correct (S A Ω π D E Q : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Levels.Correct (ρ S) (ρ A) (ρ Ω) (ρ π) (ρ D) (ρ E) (ρ Q) := by
  unfold Levels.Correct Levels.Match Levels.read Levels.Fixed Principal same fixed height
    Levels.array CaptureGuides.down Large row atLetter
  uform [Program.left, Program.right, CaptureFormula.Term.value]

theorem validated (N : Device.{u}) (S B U Ω π w q J D A r s E Q c b : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Validated N (ρ S) (ρ B) (ρ U) (ρ Ω) (ρ π) (ρ w) (ρ q)
      (ρ J) (ρ D) (ρ A) (ρ r) (ρ s) (ρ E) (ρ Q) (ρ c) (ρ b) := by
  unfold Validated indices Club
  uform [term_prod, arrays, injection, correct, standard, required N]

theorem stamped (N : Device.{u}) (S B U Ω π w q J D T : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Stamped N (ρ S) (ρ B) (ρ U) (ρ Ω) (ρ π) (ρ w) (ρ q)
      (ρ J) (ρ D) (ρ T) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ A ∈ V, ∃ r ∈ V, ∃ s ∈ V, ∃ E ∈ V, ∃ Q ∈ V,
      ∃ c ∈ V, ∃ b ∈ V, ρ T = stamp A r s E Q c b ∧
      Validated N (ρ S) (ρ B) (ρ U) (ρ Ω) (ρ π) (ρ w) (ρ q) (ρ J) (ρ D) A r s E Q c b := by
    unfold stamp CaptureFormula.pack
    uform [validated N]
  refine h.of_iff fun _ _ _ hρ ↦ ⟨?_, ?_⟩
  · rintro ⟨A, -, r, -, s, -, E, -, Q, -, c, -, b, -, he, hh⟩
    exact ⟨A, r, s, E, Q, c, b, he, hh⟩
  rintro ⟨A, r, s, E, Q, c, b, he, hh⟩
  obtain ⟨ha, hr, hs, hE, hQ, hc, hb⟩ := stamp_fields (he ▸ hρ T)
  exact ⟨_, ha, _, hr, _, hs, _, hE, _, hQ, _, hc, _, hb, he, hh⟩

/-- One raw graph contains both the guide and its certificate. -/
def Signed (N : Device.{u}) (S B U Ω π w q J R : ZFSet.{u}) :=
  ZFSet.IsFunc (insert U Ω) (ran R) R ∧
    Stamped N S B U Ω π w q J (restrict R Ω) (apply R U)

theorem signed (N : Device.{u}) (S B U Ω π w q J R : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Signed N (ρ S) (ρ B) (ρ U) (ρ Ω) (ρ π) (ρ w) (ρ q)
      (ρ J) (ρ R) := by
  have h : Uniform.{u} fun V _ ρ ↦ ZFSet.IsFunc (insert (ρ U) (ρ Ω)) (ran (ρ R)) (ρ R) ∧
      ∃ D ∈ V, D = restrict (ρ R) (ρ Ω) ∧ ∃ T ∈ V, T = apply (ρ R) (ρ U) ∧
      Stamped N (ρ S) (ρ B) (ρ U) (ρ Ω) (ρ π) (ρ w) (ρ q) (ρ J) D T := by
    uform [term_ran, term_restrict, CaptureFormula.Term.value, stamped N]
  refine h.of_iff fun _ _ _ hρ ↦ and_congr Iff.rfl ⟨?_, ?_⟩
  · rintro ⟨_, -, rfl, _, -, rfl, hh⟩
    exact hh
  exact fun hh ↦ ⟨_, restrict_mem (hρ R) (hρ Ω), rfl, _, apply_mem (hρ R) (hρ U), rfl, hh⟩

end Rule

end TopologyByExample.Forcing.CaptureSmall
