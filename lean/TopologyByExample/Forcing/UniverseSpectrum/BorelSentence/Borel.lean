/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.BorelIn
import all TopologyByExample.Forcing.Bridge.BorelInSyntax
import TopologyByExample.Forcing.Cichon.Reflection.Syntax

/-!
# Borel's conjecture as a sentence at any universe level

The first-order description of the nested-sequence principle is uniform
in the universe of sets. Close the same formula at the level used by
the forcing construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open Reflection

/-- The same sentence tests the Borel field in every transitive model at this level. -/
theorem borel_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N], Satisfies N φ ↔ BorelIn N := by
  have h : Sentential BorelIn.Bound.{u} := (Expresses.of_pure BorelIn.bound_def).sentence
  obtain ⟨φ, hs, he⟩ := h.exists_sentence
  exact ⟨φ, hs, fun N _ ↦ (he N).trans (BorelIn.bound_iff N)⟩

end TopologyByExample.Forcing.UniverseProfile
