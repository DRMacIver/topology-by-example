/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairDensity
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# An intermediate cardinality under cardinal arithmetic hypotheses

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Ordinal

namespace TopologyByExample.DiscreteAlephOmega

/-- The discrete space of cardinality aleph omega. -/
abbrev Space := WithDiscreteTopology (aleph.{0} omega0).ord.ToType

/-- Size of the discrete space. -/
theorem size : #Space = aleph omega0 := by
  exact (mk_congr (WithTopology.equiv (aleph.{0} omega0).ord.ToType ⊥)).trans (mk_ord_toType _)

/-- This cardinal is above all finite-index alephs. -/
theorem uncountable : Uncountable Space := by
  rw [← aleph0_lt_mk_iff, size, ← aleph_zero, aleph_lt_aleph]
  exact omega0_pos

/-- The cofinality of the continuum power exceeds that of aleph omega. -/
theorem ne_power : aleph.{0} omega0 ≠ 2 ^ 𝔠 := by
  intro h
  have hc := lt_cof_ord_power aleph0_le_continuum (show (1 : Cardinal.{0}) < 2 from one_lt_two)
  rw [← h, ord_aleph, cof_omega isSuccLimit_omega0, cof_omega0] at hc
  exact hc.not_ge aleph0_le_continuum

/-- A weak bound on the size by the power of the continuum is strict. -/
theorem lt_of_le (h : aleph.{0} omega0 ≤ 2 ^ 𝔠) : #Space < 2 ^ 𝔠 :=
  size ▸ h.lt_of_ne ne_power

/-- The opposite comparison rules out a strict bound. -/
theorem not_lt_of_not_le (h : ¬aleph.{0} omega0 ≤ 2 ^ 𝔠) : ¬#Space < 2 ^ 𝔠 := by
  rw [size]
  exact fun h' ↦ h h'.le

/-- Compare the size with the continuum. -/
theorem le (h : aleph.{0} omega0 ≤ 𝔠) : #Space ≤ 𝔠 := size.trans_le h

/-- The negative comparison with the continuum. -/
theorem not_le (h : ¬aleph.{0} omega0 ≤ 𝔠) : ¬#Space ≤ 𝔠 := by
  rwa [size]

end TopologyByExample.DiscreteAlephOmega
