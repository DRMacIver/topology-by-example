/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreHomotopy.Signs
import TopologyByExample.Theorems.CoreHomotopy.Glue
import TopologyByExample.Theorems.CoreHomotopy.EulerModels
import Mathlib.Data.Int.Init

/-!
# Prescribing the Euler characteristic

Wedge with an aspherical homology two-sphere or three-sphere to
increase or decrease the Euler characteristic by one. Integer induction
preserves all six signs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

variable {a g t f u q : Bool} {m : ℤ}

/-- Raise the Euler value by one without changing any sign. -/
theorem Realized.succ (h : Realized a g t f u q m) : Realized a g t f u q (m + 1) := by
  simpa only [Bool.and_true, show m + 2 - 1 = m + 1 by omega] using h.join increase

/-- Lower the Euler value by one without changing any sign. -/
theorem Realized.pred (h : Realized a g t f u q m) : Realized a g t f u q (m - 1) := by
  simpa only [Bool.and_true, add_zero] using h.join decrease

/-- The existence of a single realization with finite total rational homology
suffices to prescribe the Euler characteristic arbitrarily. -/
theorem Possible.prescribe (h : Possible a g t f u q) (m : ℤ) : Realized a g t f u q m := by
  obtain ⟨n, hn⟩ := h
  exact Int.inductionOn' m n hn (fun _ _ ih ↦ ih.succ) (fun _ _ ih ↦ ih.pred)

end TopologyByExample.CoreHomotopy
