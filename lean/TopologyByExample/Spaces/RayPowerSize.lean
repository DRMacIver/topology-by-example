/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerBasis
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Cardinalities of closed-ray powers

With an alphabet of size at most continuum, an infinite power
already has the size of a binary power with the same indices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Cardinal Topology

variable {I A : Type} [Infinite I] [Nontrivial A]

theorem size (I A : Type) : #(Space I A) = #A ^ #I := by
  change #(I → WithUpperSet A) = _
  rw [Cardinal.mk_arrow, lift_id, lift_id, Cardinal.mk_congr WithUpperSet.toUpperSet.symm]

theorem lower_size : 𝔠 ≤ #(Space I A) := by
  rw [size, ← two_power_aleph0]
  exact (power_le_power_left two_ne_zero (aleph0_le_mk I)).trans
    (power_le_power_right (two_le_iff.mpr (exists_pair_ne A)))

theorem uncountable : ¬ Countable (Space I A) := by
  intro h
  exact (aleph0_lt_continuum.trans_le lower_size).not_ge
    (Cardinal.mk_le_aleph0 (α := Space I A))

theorem size_countable [Countable I] (h : #A ≤ 𝔠) : #(Space I A) = 𝔠 := by
  rw [size, Cardinal.mk_eq_aleph0 I]
  exact power_aleph0_of_le_continuum (two_le_iff.mpr (exists_pair_ne A)) h

omit [Infinite I] in
theorem size_large (hi : #I = 𝔠) (ha : #A ≤ 𝔠) : #(Space I A) = 2 ^ 𝔠 := by
  rw [size, hi]
  exact power_eq_two_power aleph0_le_continuum (two_le_iff.mpr (exists_pair_ne A)) ha

end TopologyByExample.RayPowers
