/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Coordinating clopen tests with local homeomorphisms

A compactum can have uncountably many binary coordinates. To match
dense sets, group these coordinates into countably many batches
whose values can all be held fixed near each point used for matching.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

variable {X J : Type} [TopologicalSpace X]

/-- A system of continuous binary coordinates separating the points. -/
structure Tests (X J : Type) [TopologicalSpace X] where
  /-- Binary representation. -/
  read : X → J → Bool
  continuous : Continuous read
  injective : Injective read

/-- Local moves on a subset that preserve that subset. -/
def Moves (H : Set X) : Prop :=
  ∀ x ∈ H, ∀ U ∈ 𝓝 x, ∀ᶠ y in 𝓝 x, y ∈ H →
    ∃ e : X ≃ₜ X, e x = y ∧ EqOn e id Uᶜ ∧ ∀ z, e z ∈ H ↔ z ∈ H

/-- A schedule for protecting the coordinates on a set of movable points. -/
structure Control (T : Tests X J) where
  /-- The coordinates to protect at stage n have time at most n. -/
  time : J → ℕ
  /-- All intermediate matching points stay in this set. -/
  H : Set X
  moves : Moves H
  quiet : ∀ x ∈ H, ∀ n : ℕ, ∀ᶠ y in 𝓝 x, ∀ j, time j ≤ n → T.read y j = T.read x j

namespace Tests

variable (T : Tests X J)

theorem embedding [CompactSpace X] : IsEmbedding T.read :=
  (T.continuous.isClosedEmbedding T.injective).isEmbedding

theorem at_bit (j : J) : Continuous fun x ↦ T.read x j :=
  (continuous_apply j).comp T.continuous

end Tests

end TopologyByExample.SplitPower
