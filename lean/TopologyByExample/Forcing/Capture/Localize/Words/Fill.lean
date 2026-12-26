/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.Pointwise

/-!
# Combining a projected word with an eventual bound

Merging a list with a word can miss finitely many rows. Correct the
list to cover the word everywhere, retaining the original list
eventually. If that list came from an earlier model, its restriction
to a suitable final interval still belongs to that model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces PartitionForcing
open Filter (atTop)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (graph)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {Y H F L S : ZFSet.{u}} {r c : ℕ → ℕ}

/-- A budget for the ground model is a budget in every larger model. -/
theorem Capture.Trace.Budget.lift (hr : Budget V r) (hv : V ⊆ W) : Budget W r := by
  obtain ⟨γ, hγ⟩ := hr.code
  exact ⟨⟨γ, hv hγ.mem, hγ.func, hγ.val⟩, hr.grows, hr.one, hr.wide⟩

namespace CaptureWords

end CaptureWords

end TopologyByExample.Forcing
