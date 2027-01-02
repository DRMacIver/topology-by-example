/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Principle

/-!
# Exact lists in the ground model

The same enumeration is used for both the children of a label and
the countable sets of indices on which to close a name. After forcing
we only use the covering property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- Each list appears at arbitrarily late indices. -/
def ExactIn (V : Set ZFSet.{u}) [TransitiveModel V] (κ e : ZFSet.{u}) : Prop :=
  ∀ u ∈ funsIn V ZFSet.omega κ, ∀ a ∈ κ, ∃ s ∈ κ, a ∈ s ∧
    ∀ n ∈ ZFSet.omega, apply e (ZFSet.pair s n) = apply u n

theorem ExactIn.covers {V : Set ZFSet.{u}} [TransitiveModel V] {κ e : ZFSet.{u}}
    (h : ExactIn V κ e) : CoversIn V κ e := by
  intro u hu a ha
  obtain ⟨s, hs, h', hn⟩ := h u hu a ha
  exact ⟨s, hs, h', fun n h ↦ ⟨n, h, hn n h⟩⟩

end TopologyByExample.Forcing.RowBounds
