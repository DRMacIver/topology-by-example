/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Tests
public import TopologyByExample.Forcing.SouslinFree.Countable.Successor
import TopologyByExample.Forcing.LaverHitting.Successor

/-!
# Successor stages for one set of natural numbers

If the iterand at a successor stage preserves the interpretation of a fixed name, then the extension
property of master conditions for this name passes to the next stage.

The argument follows the proof for all sets of natural numbers in `SouslinFree/Countable`, which
adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's AI model) under
the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowHitting.At

open IndexedRows
open ProperPreservation (RowPreservingAt)

open LaverHitting.Successor (stage)

/-- In an iteration of limit length whose iterands preserve the rows named by E, master
conditions extend between any two stages. -/
theorem conditionalExtension_of_rows {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ)
    (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ) {E c τ : ZFSet.{u}}
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K) e, Evaluates K E e →
      RowPreservingAt (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e c
        (val K τ))
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : ExtendsAt ZFSet.omega M S E c τ hα :=
  extendsAt_of_rows S hproper hlim (fun γ hγ _ _ K hK e hev ↦
    fun hθ hreg h1 hp hN hP hl _ he hc hm _ ↦
      hrow γ hγ K hK e hev hθ hreg h1 hp hN hP hl he hc hm) hα

end TopologyByExample.Forcing.RowHitting.At
