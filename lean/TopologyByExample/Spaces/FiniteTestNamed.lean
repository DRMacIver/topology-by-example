/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestExampleSize
public import TopologyByExample.Spaces.FiniteTestEquality
public import TopologyByExample.Spaces.FiniteTestProfile

/-!
# Witnesses for the finite test criteria

These systems realise the distinctions between countable and
uncountable test sets, and between countable and unbounded cuts.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set Cardinal

theorem bounded_tail : bounded.HasTail := ⟨_, bounded_stabilises⟩

theorem bounded_countable : bounded.CountableCuts := bounded_reads

theorem equality_tail : (equalities OmegaOne).HasTail := ⟨_, equalities_stabilise⟩

theorem equality_finite (Y : Type) [Uncountable Y] : (equalities Y).FiniteCuts :=
  fun A ↦ (equality_iff A).mp

theorem binary_small (Y : Type) : (binary Y).SmallColumns :=
  (binary Y).small_of_countable

theorem equality_small (Y : Type) : (equalities Y).SmallColumns :=
  (equalities Y).small_of_countable

theorem identity_universal (Y : Type) : (identityTest Y).Universal :=
  fun _ ↦ ⟨(), fun x hx z hz he ↦ hz ((show x = z from he) ▸ hx)⟩

theorem equality_nat : (equalities ℕ).width = ℵ₀ :=
  (equality_width ℕ).trans mk_nat

theorem equality_first : (equalities OmegaOne).width = ℵ₁ :=
  (equality_width OmegaOne).trans omega_size

theorem identity_first : (identityTest OmegaOne).width = ℵ₁ :=
  (identity_width OmegaOne).trans omega_size

theorem binary_nat : (binary ℕ).width = 𝔠 := by
  rw [binary_width, mk_nat, two_power_aleph0]

theorem binary_first : (binary OmegaOne).width = 2 ^ (ℵ₁ : Cardinal.{0}) := by
  rw [binary_width, omega_size]

theorem binary_real : (binary ℝ).width = 2 ^ 𝔠 := by
  rw [binary_width, mk_real]

theorem binary_giant : 2 ^ 𝔠 < (binary (Set ℝ)).width := by
  rw [binary_width, mk_set, mk_real]
  exact cantor _

theorem many_real_sets : 𝔠 < #(Set ℝ) := by
  rw [mk_set, mk_real]
  exact cantor _

end TopologyByExample.FiniteTests
