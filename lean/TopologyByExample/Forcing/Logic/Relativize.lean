/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Realize

/-!
# Relativising quantifiers to a set

This file was extracted by Codex (OpenAI's AI model) from a proof by Gemini (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

/-- Relativize all quantifiers of `φ` to the set `ρ h`. -/
def relativize (h : ℕ) : ZFFormula → ZFFormula
  | .eq i j => .eq i j
  | .mem i j => .mem i j
  | .and φ ψ => .and (relativize h φ) (relativize h ψ)
  | .not φ => .not (relativize h φ)
  | .ex φ => .ex (.and (.mem 0 (h + 1)) (relativize (h + 1) φ))

/-- Semantics of `relativize`. -/
theorem realize_relativize {V : Set ZFSet.{u}} (φ : ZFFormula) (h : ℕ) (ρ : ℕ → ZFSet.{u})
    (htr : ∀ z ∈ ρ h, z ∈ V) :
    Realize V (relativize h φ) ρ ↔ Realize { z | z ∈ ρ h } φ ρ := by
  induction φ generalizing h ρ with
  | eq i j => rfl
  | mem i j => rfl
  | and φ ψ ih₁ ih₂ =>
    simp only [relativize, Realize, ih₁ h ρ htr, ih₂ h ρ htr]
  | not φ ih =>
    simp only [relativize, Realize, ih h ρ htr]
  | ex φ ih =>
    simp only [relativize, Realize]
    constructor
    · rintro ⟨z, -, hzH, hφ⟩
      exact ⟨z, hzH, (ih (h + 1) (envCons z ρ) htr).mp hφ⟩
    · rintro ⟨z, hzH, hφ⟩
      exact ⟨z, htr z hzH, hzH, (ih (h + 1) (envCons z ρ) htr).mpr hφ⟩

end TopologyByExample.Forcing
