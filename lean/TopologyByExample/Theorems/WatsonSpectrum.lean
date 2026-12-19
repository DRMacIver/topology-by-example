/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WatsonBounds
public import TopologyByExample.Theorems.WatsonTopology
public import TopologyByExample.Theorems.WatsonTree

/-!
# Exact sizes of families of complementary T₁ topologies

The bound by traces is attained whenever the set absorbs countable powers
and its size lies between the continuum and the power set of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Watson

variable {X I : Type}

/-- In the indicated cardinal interval, the countable power condition gives the exact
spectrum, including the upper endpoint, with the index set prescribed. -/
theorem spectrum (hc : 𝔠 ≤ #X) (hpow : #X ^ ℵ₀ = #X) (hmax : #X ≤ 2 ^ 𝔠) :
    (∃ t : I → TopologicalSpace X, Complementary t) ↔ #I ≤ 2 ^ 𝔠 := by
  have : Uncountable X := aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le hc)
  constructor
  · rintro ⟨t, ht⟩
    exact ht.trace_bound.trans (max_le hmax le_rfl)
  · intro hi
    obtain ⟨e⟩ : Nonempty (I ↪ Set ℝ) := by rwa [← Cardinal.le_def, mk_set, mk_real]
    obtain ⟨s, ha, hb⟩ := large_family hc hpow hmax
    exact ⟨s ∘ e, fun i ↦ ha _, fun i j hij ↦ hb _ _ (e.injective.ne hij)⟩

/-- The complete spectrum for any infinite cardinal that absorbs countable powers. -/
theorem countable_power_spectrum [Infinite X] (hpow : #X ^ ℵ₀ = #X) :
    (∃ t : I → TopologicalSpace X, Complementary t) ↔ #I ≤ max #X (2 ^ 𝔠) := by
  rcases le_total #X (2 ^ 𝔠) with h | h
  · have hc : 𝔠 ≤ #X := by
      calc
        𝔠 = ℵ₀ ^ ℵ₀ := aleph0_power_aleph0.symm
        _ ≤ #X ^ ℵ₀ := power_le_power_right (aleph0_le_mk X)
        _ = #X := hpow
    rw [max_eq_right h]
    exact spectrum hc hpow h
  · rw [max_eq_left h]
    exact large_spectrum h

/-- On the reals the largest family has size two to the continuum. -/
theorem real_spectrum :
    (∃ t : I → TopologicalSpace ℝ, Complementary t) ↔ #I ≤ 2 ^ 𝔠 :=
  spectrum (by rw [mk_real]) (by simp [mk_real]) (by rw [mk_real]; exact (cantor _).le)

/-- All power sets of infinite sets of size at most the continuum give the same spectrum. -/
theorem powerset_spectrum [Infinite X] (h : #X ≤ 𝔠) :
    (∃ t : I → TopologicalSpace (Set X), Complementary t) ↔ #I ≤ 2 ^ 𝔠 := by
  apply spectrum
  · rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero (aleph0_le_mk X)
  · rw [mk_set, ← power_mul, mul_eq_left (aleph0_le_mk X) (aleph0_le_mk X) aleph0_ne_zero]
  · rw [mk_set]
    exact power_le_power_left two_ne_zero h

end TopologyByExample.Watson
