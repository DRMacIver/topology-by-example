/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.Forcing.OrbitUT.Basic
import TopologyByExample.Forcing.Principles.Sentences

/-!
# The sentence for a labelled tower

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitUT

open TransitiveModel TreePoset CaptureFormula

private theorem all_gaps {D : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop} :
    (∀ γ δ, Gap D γ δ → P γ δ) ↔
      ∀ γ ∈ D, ∀ δ ∈ D, γ ∈ δ → (∀ ξ ∈ D, γ ∈ ξ → ξ ∉ δ) → P γ δ :=
  ⟨fun h γ hγ δ hδ h₁ h₂ ↦ h γ δ ⟨hγ, hδ, h₁, h₂⟩,
    fun h γ δ hg ↦ h γ hg.1 δ hg.2.1 hg.2.2.1 hg.2.2.2⟩

private theorem u_selects : Uniform.{u} fun _ _ ρ ↦
    Selects (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  simp only [Selects, Reads, iff_true, iff_false]
  uform_auto

private theorem u_tests : Uniform.{u} fun V _ ρ ↦
    Tests V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  simp only [Tests, all_gaps, Reads]
  uform_auto [u_selects]

private theorem u_qset : Uniform.{u} fun V _ ρ ↦ IsQSetIn V (ρ 0) := by
  unfold IsQSetIn InTreeBody cantorRealsIn
  uform_auto

private theorem u_tower : Uniform.{u} fun V _ ρ ↦ IsIncOmega1TowerIn V (ρ 0) := by
  unfold IsIncOmega1TowerIn
  uform_auto

/-- A closed sentence expressing the labelled tower principle. -/
theorem LabelledIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (V : Set ZFSet.{0}) [TransitiveModel V], Satisfies V φ ↔ LabelledIn V :=
  HasSentence.of_uniform (by
    unfold LabelledIn IsClubIn IsClubInAt cantorRealsIn
    uform_auto [u_tower, u_qset, u_tests])

end TopologyByExample.Forcing.OrbitUT
