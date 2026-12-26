/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.FilterLimits
public import TopologyByExample.Forcing.Capture.Signs.Small.RatioLimit

/-!
# Projecting a bounded coefficient by its rational cuts

Each comparison with a rational has a Boolean value. Its image tells
whether the comparison holds eventually. The resulting real coefficient
is canonical, and composition of the Boolean maps gives the same real
as taking two successive limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter Topology Language ForcingPoset

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier}
  {f : BoundedLatticeHom Q.completion P.completion}
  {g : BoundedLatticeHom R.completion Q.completion} {C : ℝ}

/-- Each rational cut of the function has a Boolean value. -/
def HasCuts (F : Q.Generics → ℝ) : Prop :=
  ∀ q, ∃ a : Q.completion, ∀ y : Q.Generics, y.property.point a ↔ fraction q < F y

/-- Read the coefficient through a finite Boolean homomorphism. -/
def scalar (f : BoundedLatticeHom Q.completion P.completion) (F : Q.Generics → ℝ)
    (x : P.Generics) : ℝ :=
  ratioLimit (Q.truthFilter (x.property.point.comp f)) F

theorem HasCuts.tendsto {F : Q.Generics → ℝ} (h : HasCuts F) (x : P.Generics)
    (hb : ∀ᶠ y in Q.truthFilter (x.property.point.comp f), |F y| ≤ C) :
    Tendsto F (Q.truthFilter (x.property.point.comp f)) (𝓝 (scalar f F x)) := by
  apply ratioLimit_spec hb
  intro q
  obtain ⟨_, ha⟩ := h q
  exact truthFilter_decides ha

end TopologyByExample.Forcing.CaptureSmall.Walsh
