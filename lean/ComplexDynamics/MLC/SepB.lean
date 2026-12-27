/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SepA
public import MLC.YzM

public section

/-! # `RootOff` for the base of the puzzle: the hypothesis `hR` of `Yoc.base_of`

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set

namespace MLC.Yoc
open MLC.Fib MLC.MilS MLC.Btt MLC.WakeD MLC.ParamFacts MLC.StarRot MLC.DynR

/-- **A continuum of parameters of `Mrep` in the base does not contain its root.** -/
theorem rootOff {Θ : Finset ℝ} {W : Set ℂ} {α : ℂ → ℂ} {n : ℕ} {t t' : ℝ} {r : ℂ} (B : Base Θ W α) (R : Root Θ W α n t t' r) : RootOff W r := fun K hKM hK hKc hKW hrep hne => by
  have hr : r ∉ W := fun h => connectedComponentIn_subset _ _ (R.wp h) (Or.inr rfl)
  exact Sep.root_off R.po B.opn B.conn hr (fun c hc => ⟨(B.fix c hc.1).1, (lands_M itf.boe itf.eq hc.2).1 (R.lan c hc.1).1⟩) hKM hK hKc hKW (fun c hc => (hrep hc).2.1) hne

end MLC.Yoc
