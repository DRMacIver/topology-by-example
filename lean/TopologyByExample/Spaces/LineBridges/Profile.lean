/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Rational
public import TopologyByExample.Theorems.LineBridges.Order

/-!
# Homeomorphism properties of the periodic example

The group is discrete in the compact-open topology. Translating
by the basic period gives an element of infinite order without
fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Example

theorem countable : CountableHomeomorphismGroup PeriodicLine :=
  periodic.rows.countable_group (periodic.dense_row 0)

theorem compact_open : CompactOpenHomeoGroup PeriodicLine :=
  periodic.rows.compact_open (periodic.dense_row 0)

theorem period : Pattern.Period (range periodic.offset) √2 := by
  simpa only [periodic_offset, Rat.cast_one, mul_one] using rational_period 1

theorem not_torsion : ¬ TorsionHomeomorphismGroup PeriodicLine :=
  periodic.not_torsion period basic_positive.ne'

theorem no_homeo_fixed : ¬ HomeomorphismFixedPointProperty PeriodicLine :=
  periodic.not_homeo_fixed period basic_positive.ne'

end Example

end TopologyByExample.LineBridges
