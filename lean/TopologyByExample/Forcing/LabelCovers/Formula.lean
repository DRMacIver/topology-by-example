/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Order
public import TopologyByExample.Forcing.Definability.Uniform
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# A uniform formula for preservation by an order on a fixed ordinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open TreePoset FormulaMeta

/-- The preservation assertion for a pair of parameters, allowing an additional first
variable for the general bookkeeping theorem. -/
def Test (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∀ B ∈ V, ∀ H ∈ V, ZFSet.pair B H = ρ 3 → Preserves V (ρ 2) (ρ 1) B H

theorem uniform_test : Uniform.{u} Test := by
  unfold Test Preserves OrderHits OrderCovers Agree Covers
  uform_auto

end TopologyByExample.Forcing.LabelCovers
