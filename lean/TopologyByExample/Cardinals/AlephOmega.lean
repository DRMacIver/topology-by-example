/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# The first singular cardinal and its successor

These inequalities place the two cardinals occurring in the Kojman–Shelah
space above the finite-index alephs in cardinal comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal
open scoped Ordinal

namespace TopologyByExample.Cardinals

/-- The second uncountable cardinal is below the first singular cardinal. -/
theorem aleph_two_lt_aleph_omega : (ℵ_ 2 : Cardinal.{0}) < ℵ_ ω :=
  aleph.strictMono (by simp)

/-- The first singular cardinal is uncountable. -/
theorem aleph0_lt_aleph_omega : ℵ₀ < (ℵ_ ω : Cardinal.{0}) :=
  aleph0_lt_aleph.mpr (by simp)

/-- The first singular cardinal is strictly below its successor. -/
theorem aleph_omega_lt_succ : (ℵ_ ω : Cardinal.{0}) < Order.succ (ℵ_ ω) :=
  Order.lt_succ _

end TopologyByExample.Cardinals
