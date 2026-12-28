/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TsabanDSpace

/-!
# Scheduling support requests and tests on binary rows

The construction under diamond tests every later row. Allowing exemptions
also permits a test to be registered after the bound on its columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DiamondRows

open Tsaban

/-- A schedule presents countable support requests and lists of candidate
tuples. Each test specifies which later rows it need not control. -/
structure Schedule where
  /-- A tag of zero requests a support. Other tags specify tuple lengths. -/
  guess : Ω → ℕ × Set Ω
  /-- Every countable set appears as a support request after all its elements. -/
  support_guess : ∀ {I : Set Ω}, I.Countable → ∃ a, I ⊆ Iio a ∧ guess a = (0, I)
  /-- Rows exempt from the test at a given stage. -/
  exempt : Ω → Set Cantor

end TopologyByExample.DiamondRows
