/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Forcing.MeasuredQSet.Narrow
public import TopologyByExample.Forcing.PartitionTight.Arithmetic

/-!
# Sparse tests for complements of slaloms

Each value carries a short list of tags. It escapes the slalom exactly when the list
contains the designated tag. Only the incidence relation needs to be arithmetic.
The tags themselves may depend on the stage of the ground construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.MeasuredQSet

open CreatureQSet PartitionTight

/-- A narrow list of possible witnesses to a value escaping a slalom. -/
def Tagged (S : ℕ → Set ℕ) : Prop :=
  ∃ (A : ℕ → ℕ → ℕ → Prop) (w tag : ℕ → ℕ),
    (∀ 𝒩 : Set (Set ℕ), ArithClosed 𝒩 →
      Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ A p.1 p.2.1 p.2.2) ∧ Narrow w ∧
    (∀ q, tag q ∉ S q) ∧ ∀ q v, v < Num.P q → (∀ t, A q v t → t < Num.P q) ∧
      {t | A q v t}.encard ≤ w q ∧ (v ∉ S q ↔ A q v (tag q))

end TopologyByExample.Forcing.MeasuredQSet
