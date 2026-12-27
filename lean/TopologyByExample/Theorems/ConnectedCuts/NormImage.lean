/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.RestrictedNorm
public import TopologyByExample.Theorems.ConnectedCuts.LateMask

/-!
# Continuum many distinct restricted norm values

Beyond an initial segment containing the chosen subspace, every coset
through a tail vector contains precisely one tail vector. Thus the
restricted norm of a tail-subspace indicator recovers all its values
on the nonzero tail vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Window

variable {W : Window} {n : ℕ}

theorem record_tail {a : V} (hW : W.val ≤ (initial n).val)
    (ha : a ∈ tailSpace n) (hne : a ≠ 0) {L : Flat} (hL : L ≤ tailSpace n) :
    W.record (code L) a = Conj5PolishCutSubgroup.indicator L a := by
  classical
  rw [code, record_restriction (tail_ne hW ha hne), norm_apply,
    Finset.sum_eq_single_of_mem 0 (W.property.mem_toFinset.mpr W.val.zero_mem)]
  · rw [add_zero]
  · intro w hw hn
    have hm : a + w ∉ L :=
      fun h ↦ hn (tail_sum ha (hW (W.property.mem_toFinset.mp hw)) (hL h))
    exact ite_eq_right hm

open Classical in
theorem record_odd (hW : W.val ≤ (initial n).val) (S : Set ℕ) (i : ℕ) :
    W.record (code (lateMask n S)) (basisPoint (2 * (n + i) + 1)).val =
      if i ∈ S then 1 else 0 := by
  rw [record_tail (L := lateMask n S) hW (tail_basis (i := 2 * (n + i) + 1)
    (by omega)) (basisPoint _).property inf_le_left]
  change (if (basisPoint (2 * (n + i) + 1)).val ∈ lateMask n S then (1 : Scalar)
    else 0) = _
  simp only [lateMask_odd]

theorem record_injective (hW : W.val ≤ (initial n).val) :
    Injective (W.record ∘ code ∘ lateMask n) := by
  classical
  intro S T h
  ext i
  have he := congrFun h (basisPoint (2 * (n + i) + 1)).val
  simp only [Function.comp_apply, record_odd hW] at he
  by_cases hs : i ∈ S <;> by_cases ht : i ∈ T <;> simp_all

theorem record_uncountable (W : Window) : ¬ (W.record '' (subgroup : Set Bits)).Countable := by
  obtain ⟨n, hn⟩ := finite_subset_initial W.property
  have hi := W.record_injective hn
  intro h
  obtain ⟨g, hg⟩ := Set.countable_iff_exists_injOn.mp h
  exact cantor_injective (g ∘ W.record ∘ code ∘ lateMask n) fun _ _ he ↦ hi
    (hg (mem_image_of_mem _ (code_mem_subgroup (lateMask_infinite _ _)))
      (mem_image_of_mem _ (code_mem_subgroup (lateMask_infinite _ _))) he)

end Window

end TopologyByExample.ConnectedCuts.Boolean
