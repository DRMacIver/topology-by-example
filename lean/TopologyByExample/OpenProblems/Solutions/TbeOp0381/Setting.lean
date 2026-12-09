/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Control

/-!
# The hypotheses of Balogh's construction

`Setting req ctrl` collects what the proof that Balogh's space is not countably metacompact uses
about the listing `req` of requests along the stages and the listing `ctrl` of control pairs along
the columns: the frame is good (so the space is normal and screenable), countable sets of columns
are bounded, every control pair has a countable set of columns, and every control pair with a
countable set of columns and a countable table supported on traces occurs arbitrarily late.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.ScreenableDowker

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]

/-- The hypotheses on the listings of requests and control pairs used in Balogh's argument. -/
structure Setting (req : I → Request C) (ctrl : C → Ctrl C) : Prop where
  /-- The frame is good: the space is normal and screenable. -/
  good : (baloghFrame req ctrl).Good
  /-- Countable sets of columns are strictly bounded. -/
  bounded : ∀ s : Set C, s.Countable → ∃ β, ∀ γ ∈ s, γ < β
  /-- Every control pair has a countable set of columns. -/
  countable_A : ∀ β, (ctrl β).A.Countable
  /-- Every control pair with a countable set of columns and a countable table supported on
  traces occurs arbitrarily late. -/
  recurrent : ∀ c : Ctrl C, c.A.Countable → {r | c.d r ≠ none}.Countable →
    (∀ r, c.d r ≠ none → trace c.A r = r) → ∀ β₀, ∃ β, β₀ < β ∧ ctrl β = c

end TopologyByExample.ScreenableDowker
