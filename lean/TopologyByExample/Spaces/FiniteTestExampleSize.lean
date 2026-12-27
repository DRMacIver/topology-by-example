/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestExamples
public import TopologyByExample.Spaces.FiniteTestWidth
public import TopologyByExample.Spaces.FiniteTestDomination

/-!
# Widths of the binary and ordinal examples

The full binary family has one test for every subset. Equality tests
on an infinite set have the size of that set, as does a single
injective test with no unused labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set Cardinal

theorem binary_tests (Y : Type) [Infinite Y] : Uncountable (binary Y).I := by
  change Uncountable (Set Y)
  apply aleph0_lt_mk_iff.mp
  rw [mk_set]
  exact (aleph0_le_mk Y).trans_lt (cantor _)

theorem binary_width (Y : Type) [Infinite Y] : (binary Y).width = 2 ^ #Y := by
  change max ℵ₀ (max #(Set Y) #Bool) = _
  have h := (aleph0_le_mk Y).trans (cantor _).le
  rw [mk_set, mk_bool, max_eq_left ((show 2 ≤ ℵ₀ by simp).trans h), max_eq_right h]

theorem equality_width (Y : Type) [Infinite Y] : (equalities Y).width = #Y := by
  change max ℵ₀ (max #Y #Bool) = _
  have h := aleph0_le_mk Y
  rw [mk_bool, max_eq_left ((show 2 ≤ ℵ₀ by simp).trans h), max_eq_right h]

theorem identity_width (Y : Type) [Infinite Y] : (identityTest Y).width = #Y := by
  change max ℵ₀ (max #Unit #Y) = _
  have h := aleph0_le_mk Y
  rw [mk_unit, max_eq_right (one_le_aleph0.trans h), max_eq_right h]

theorem bounded_width : bounded.width = ℵ₁ := by
  change max ℵ₀ (max #OmegaOne #(Option OmegaOne)) = _
  rw [mk_option, add_one_eq (aleph0_le_mk OmegaOne), max_self, omega_size,
    max_eq_right aleph0_lt_aleph_one.le]

end TopologyByExample.FiniteTests
