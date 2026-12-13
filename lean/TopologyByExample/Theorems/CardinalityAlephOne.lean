/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Spaces of cardinality aleph one

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample.CardinalityAlephOne

universe u v
variable {X : Type u} {Y : Type v}

/-- Homeomorphisms preserve cardinality aleph one. -/
theorem invariant [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X = aleph 1 ↔ #Y = aleph 1 := by
  have h : (lift.{v} #X = lift.{v} (aleph.{u} 1)) ↔
      (lift.{u} #Y = lift.{u} (aleph.{v} 1)) := by
    rw [e.toEquiv.lift_cardinal_eq, lift_aleph, lift_aleph, Ordinal.lift_one, Ordinal.lift_one]
  simpa only [lift_inj] using h

/-- A set of cardinality aleph one is uncountable. -/
theorem not_countable (h : #X = aleph 1) : ¬ Countable X := by
  rw [← mk_le_aleph0_iff, h]
  exact aleph0_lt_aleph_one.not_ge

/-- A set of cardinality aleph one has size at most continuum. -/
theorem atMostContinuum (h : #X = aleph 1) : #X ≤ 𝔠 :=
  h.le.trans aleph_one_le_continuum

/-- Adding a single point preserves cardinality aleph one. -/
theorem onePoint (h : #X = aleph 1) : #(OnePoint X) = aleph 1 := by
  change #(Option X) = aleph 1
  rw [mk_option, h]
  exact add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))

/-- A product of two sets of size aleph one has size aleph one. -/
theorem prod (h : #X = aleph 1) (k : #Y = aleph 1) : #(X × Y) = aleph 1 := by
  rw [mk_prod, h, k, lift_aleph, lift_aleph, Ordinal.lift_one, Ordinal.lift_one,
    mul_eq_self (aleph0_le_aleph _)]

/-- Multiplication by a nonempty countable set preserves cardinality aleph one. -/
theorem prod_countable (h : #X = aleph 1) (k : Countable Y) :
    IsEmpty Y ∨ #(X × Y) = aleph 1 := by
  rcases isEmpty_or_nonempty Y with he | hn
  · exact .inl he
  right
  rw [mk_prod, h, lift_aleph, Ordinal.lift_one]
  exact mul_eq_left (aleph0_le_aleph _)
    ((show lift.{u} #Y ≤ ℵ₀ by simp).trans (aleph0_le_aleph _)) (by simp [mk_ne_zero Y])

/-- Aleph two strictly exceeds aleph one. -/
theorem ne_of_alephTwo (h : #X = aleph 2) : #X ≠ aleph 1 := by
  rw [h]
  exact (aleph.strictMono one_lt_two).ne'

/-- A power set of a set of size aleph one has larger cardinality. -/
theorem ne_of_power (h : #X = 2 ^ aleph 1) : #X ≠ aleph 1 := by
  rw [h]
  exact (cantor _).ne'

/-- The cardinality of sequences of elements of aleph omega exceeds aleph one. -/
theorem ne_of_sequences (h : #X = aleph Ordinal.omega0 ^ ℵ₀) : #X ≠ aleph 1 := by
  rw [h]
  exact ((aleph.strictMono Ordinal.one_lt_omega0).trans_le (self_le_power _ one_le_aleph0)).ne'

end TopologyByExample.CardinalityAlephOne
