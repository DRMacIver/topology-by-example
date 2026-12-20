/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Cardinals.Inequalities

/-!
# Comparing the successor of the continuum with its power set

The upper-set ordinal of cardinality the successor of the continuum
can be strictly smaller than the power set of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal Order
open scoped Cardinal Ordinal

namespace TopologyByExample.UpperSetSupercontinuumOrdinal

universe u

private theorem gch_power (h : Cardinals.GCH.{u}) :
    2 ^ (𝔠 : Cardinal.{0}) = Order.succ 𝔠 := by
  apply Cardinal.lift_injective.{u}
  simpa using h _ aleph0_le_continuum

private theorem succ_lt (h : (𝔠 : Cardinal.{0}) < aleph ω) :
    Order.succ 𝔠 < aleph.{0} ω := by
  obtain ⟨a, ha, hc⟩ := (isNormal_aleph.lt_iff_exists_lt Ordinal.isSuccLimit_omega0).mp h
  exact (Order.succ_le_of_lt hc).trans_lt (aleph_lt_aleph.mpr ha)

/-- Under GCH the power set of the continuum has size below aleph-omega. -/
theorem small_power (h : Cardinals.GCH.{u}) : ¬ aleph.{0} ω ≤ 2 ^ 𝔠 := by
  rw [gch_power h]
  apply not_le.mpr
  apply succ_lt
  have hc : (𝔠 : Cardinal.{0}) = aleph 1 := by
    apply Cardinal.lift_injective.{u}
    simpa using Cardinals.ch_of_gch h
  rw [hc]
  exact aleph_lt_aleph.mpr Ordinal.one_lt_omega0

/-- The ordinal fits strictly below the power set across a gap at aleph-omega. -/
theorem lt_power (hc : ¬ aleph.{0} ω ≤ 𝔠) (hp : aleph.{0} ω ≤ 2 ^ 𝔠) :
    #Space < 2 ^ 𝔠 := by
  change #(Order.succ Cardinal.continuum.{0}).ord.ToType < 2 ^ 𝔠
  rw [mk_ord_toType]
  exact (succ_lt (lt_of_not_ge hc)).trans_le hp

/-- Under GCH the ordinal has the same cardinality as the power set. -/
theorem not_lt_power (h : Cardinals.GCH.{u}) : ¬ #Space < 2 ^ 𝔠 := by
  change ¬ #(Order.succ Cardinal.continuum.{0}).ord.ToType < 2 ^ 𝔠
  rw [mk_ord_toType, gch_power h]
  exact lt_irrefl _

end TopologyByExample.UpperSetSupercontinuumOrdinal
