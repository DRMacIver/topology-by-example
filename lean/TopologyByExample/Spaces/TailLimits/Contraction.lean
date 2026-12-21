/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TailLimits
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Algebra.Order.Archimedean.Real.Basic

/-!
# Contracting an upper chain with many limits

At positive times the contraction is constant in the space variable.
The chain index tends to infinity as the time decreases to zero, so
every nonempty open set contains the image at all sufficiently small
positive times.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.TailLimits

open Space

private def early (n : ℕ) : Set I := {t | ((n - 1 : ℕ) : ℝ) * t.val < 1}

private theorem early_open (n : ℕ) : IsOpen (early n) :=
  isOpen_lt (continuous_const.mul continuous_subtypeVal) continuous_const

private theorem early_iff (n : ℕ) {t : I} (ht : t ≠ 0) :
    t ∈ early n ↔ n ≤ ⌈1 / t.val⌉₊ := by
  cases n with
  | zero => simp [early]
  | succ n =>
    have hp : 0 < t.val := unitInterval.coe_pos.mpr (unitInterval.pos_iff_ne_zero.mpr ht)
    change (n : ℝ) * t.val < 1 ↔ n < ⌈1 / t.val⌉₊
    rw [Nat.lt_ceil, lt_div_iff₀ hp]

private def shrink (z : I × Space) : Space :=
  if z.1 = 0 then z.2 else step ⌈1 / z.1.val⌉₊

private theorem continuous_shrink : Continuous shrink := by
  classical
  refine continuous_def.mpr fun U hu ↦ ?_
  rcases U.eq_empty_or_nonempty with rfl | h
  · rw [preimage_empty]
    exact isOpen_empty
  have hex := tail_of_nonempty hu h
  let n := Nat.find hex
  have hs (m : ℕ) : step m ∈ U ↔ n ≤ m :=
    ⟨fun hm ↦ Nat.find_min' hex (hu.1 m hm), fun hm ↦ Nat.find_spec hex (step_mem.mpr hm)⟩
  have he : shrink ⁻¹' U = Prod.fst ⁻¹' early n ∩
      (Prod.fst ⁻¹' {0}ᶜ ∪ Prod.snd ⁻¹' U) := by
    ext ⟨t, x⟩
    by_cases ht : t = 0
    · simp [shrink, ht, early]
    · simp [shrink, ht, hs, early_iff n ht]
  rw [he]
  exact ((early_open n).preimage continuous_fst).inter
    ((isClosed_singleton.isOpen_compl.preimage continuous_fst).union (hu.preimage continuous_snd))

/-- The chain contracts the entire space, including its distinct limits. -/
theorem contractible : ContractibleSpace Space := by
  refine (contractible_iff_id_nullhomotopic Space).mpr ⟨step 1, ⟨?_⟩⟩
  exact {
    toFun := shrink
    continuous_toFun := continuous_shrink
    map_zero_left := fun x ↦ by simp [shrink]
    map_one_left := fun x ↦ by simp [shrink] }

end TopologyByExample.TailLimits
