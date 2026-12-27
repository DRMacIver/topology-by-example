/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerSpread
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.Separation

/-!
# Jones's inequality in split Cantor squares

The discrete family of pairs has as many points as there are
bases to split. Complete normality bounds its powerset by the
continuum, a restriction already effective in the square.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem not_countable_spread (h : Two I) : ¬CountableSpread (I → A.Point) := by
  obtain ⟨D, hd, he⟩ := A.split_pairs I h
  intro hc
  exact A.uncountable (le_aleph0_iff_set_countable.mp (he.ge.trans
    (le_aleph0_iff_set_countable.mpr (hc.out _ hd))))

variable [Countable I]

theorem jones (h : Two I) [CompletelyNormalSpace (I → A.Point)] : 2 ^ #A.Y = 𝔠 := by
  obtain ⟨D, hd, he⟩ := A.split_pairs I h
  have := A.separable I
  have := isDiscrete_iff_discreteTopology.mp hd
  apply le_antisymm
  · rw [← he]
    exact two_pow_mk_le_continuum_of_completelyNormalSpace (s := D)
  exact two_power_aleph0.ge.trans (power_le_power_left two_ne_zero A.many.le)

theorem no_complete_if_two_pow (h : Two I) (hc : (2 : Cardinal.{0}) ^ ℵ₁ ≠ 𝔠) :
    ¬CompletelyNormalSpace (I → A.Point) := by
  intro _
  refine hc (le_antisymm ?_ ?_)
  · exact (power_le_power_left two_ne_zero (aleph_one_le_iff.mpr A.many)).trans_eq (A.jones I h)
  exact two_power_aleph0.ge.trans (power_le_power_left two_ne_zero aleph0_lt_aleph_one.le)

theorem no_complete_if_large (h : Two I) (he : #A.Y = 𝔠) :
    ¬CompletelyNormalSpace (I → A.Point) := by
  intro _
  exact (Cardinal.cantor _).ne' ((A.jones I h).trans he.symm)

end SplitSet

end TopologyByExample.SplitPower
