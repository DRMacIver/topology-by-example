/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PoolOracle

/-!
# Schedules for finite pools

At active stages the gate tends to the stage ordinal. At other stages we
place no ladder. Any stage can impose finitely many initial requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order Filter

namespace TopologyByExample.LabelledLadders

/-- A choice of endpoints, finite exhaustions and cofinal sequences. -/
structure Schedule where
  /-- Stages at which to place a ladder. -/
  active : Set I
  /-- The requested endpoint. -/
  tip : I → I
  /-- Each endpoint has stationarily many active stages. -/
  station : ∀ x, IsStationary {a ∈ active | tip a = x}
  /-- Empty stages can be chosen at closure points. -/
  quiet : ∀ f : I → I, ∃ a, IsSuccLimit a ∧ a ∉ active ∧ ∀ b < a, f b < a
  /-- Finite initial segments of an enumeration. -/
  A : I → ℕ → Finset I
  /-- The enumeration stays below the stage. -/
  below : ∀ a n i, i ∈ A a n → i < a
  /-- The initial segments increase. -/
  mono : ∀ a, Monotone (A a)
  /-- They exhaust the earlier stages. -/
  exhaust : ∀ a i, i < a → ∃ n, i ∈ A a n
  /-- Initial lower bound at the stage. -/
  start : I → ℕ
  /-- The starting bound suffices for any prescribed intersection and tail. -/
  seed : ∀ s : Finset I, ∀ k : ℕ, ∃ a, s ⊆ A a (start a) ∧ k ≤ start a
  /-- A gate below which points are discarded. -/
  gate : I → ℕ → I
  /-- Gates precede active stages. -/
  lt : ∀ a ∈ active, ∀ n, gate a n < a
  /-- Gates eventually pass every earlier point. -/
  high : ∀ a ∈ active, ∀ b < a, ∀ᶠ n in atTop, b ≤ gate a n

end TopologyByExample.LabelledLadders
