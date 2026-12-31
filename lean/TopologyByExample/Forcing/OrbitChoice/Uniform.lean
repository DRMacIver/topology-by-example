/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitChoice.Basic
public import TopologyByExample.Forcing.Definability.Uniform
import TopologyByExample.Forcing.FreeHechler.Presentation
import TopologyByExample.Forcing.FreeQSet.Uniform
import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula

/-!
# A formula recognizing the single factors

The enumeration and, in the Laver–Prikry case, the ultrafilter base can be
quantified over the current transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitChoice

open TransitiveModel TreePoset CaptureFormula Hechler

private theorem uniform_avoid : Uniform.{u} fun _ _ ρ ↦
    Avoid.IsCopy (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h : Uniform.{u} fun _ _ ρ ↦
      Avoid.CopyRaw (ρ 0) (ρ 1) (ρ 2) (ρ 3) Hechler.FS ZFSet.omega := by
    have hr := Uniform.bounded (Avoid.delta0_copyRaw.{u} 0 1 2 3 4 5)
    unfold Hechler.FS
    uform_auto [hr, CaptureIteration.words_term]
  exact h.of_iff fun _ _ _ _ ↦ Avoid.copyRaw_iff

private theorem term_dual : Term.{u} fun V _ ρ ↦ Tower.dual V (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ Tower.dual_mem (h 0)) ?_
  simp only [Tower.dual, ZFSet.mem_sep, Hechler.FS]
  uform_auto [CaptureIteration.words_term]

private theorem uniform_good : Uniform.{u} fun V _ ρ ↦
    Tower.Good V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∃ D ∈ ρ 2, D = D) ∧
      (∀ D ∈ ρ 2, D ⊆ ZFSet.omega ∧ Often (· ∈ D)) ∧
      (∀ D ∈ ρ 2, ∀ D' ∈ ρ 2, ∃ E ∈ ρ 2, E ⊆ D ∧ E ⊆ D') ∧
      (∀ X ∈ V, ∃ D ∈ ρ 2, (∀ k ∈ D, k ∈ X) ∨ ∀ k ∈ D, k ∉ X) ∧
      ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega f →
        ∃ D ∈ ρ 2, Tower.Tame (ρ 0) (ρ 1) f D := by
    unfold Often Tower.Tame
    uform_auto
  exact h.of_iff fun _ _ _ _ ↦
    ⟨fun ⟨⟨D, hD, _⟩, a, b, c, d⟩ ↦ ⟨⟨D, hD⟩, a, b, c, d⟩,
      fun ⟨⟨D, hD⟩, a, b, c, d⟩ ↦ ⟨⟨D, hD, rfl⟩, a, b, c, d⟩⟩

private theorem uniform_mem : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ V :=
  (Uniform.bounded (PureDelta0.eq 0 0)).of_iff fun _ _ _ h ↦
    ⟨fun _ ↦ h 0, fun _ ↦ rfl⟩

/-- One formula recognizes the desired order from its tag and parameter. -/
theorem uniform_kind : Uniform.{u} fun V _ ρ ↦ Kind V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Kind Prikry FreePoset.promises
  uform_auto [uniform_mem, Hechler.uniform_isCopy, uniform_good, uniform_avoid, term_dual,
    FreeQSet.uniform_copy, FreeQSet.term_cantor, FreePoset.uniform_thin,
    FreePoset.uniform_isCopy, FreePoset.term_free, FreePoset.term_bounded]

end TopologyByExample.Forcing.OrbitChoice
