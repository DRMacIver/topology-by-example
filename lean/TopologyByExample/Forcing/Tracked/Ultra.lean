/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Product

/-!
# Simultaneous adherence at a missing ultrafilter

The vertical fibre over an ultrafilter at a point of the remainder
will be witnessed by one countable relation throughout a late level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Product adherence at a missing ultrafilter and a path in the remainder
extends to a whole late fibre, witnessed by a countable subrelation. -/
def ReachesUltra (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u}) (R k z : ZFSet.{u}) :
    Prop :=
  ∀ E ∈ V, E ⊆ ZFSet.prod T.X (aleph1In V) → ∀ p ∈ T.R, NearUltra V T R k z E p →
    ∃ d ∈ V, d ⊆ E ∧ IsCountableIn V d ∧ ∃ b ∈ aleph1In V,
      ∀ x ∈ T.X, T.At p b x → NearUltra V T R k z d x

end TopologyByExample.Forcing.Tracked
