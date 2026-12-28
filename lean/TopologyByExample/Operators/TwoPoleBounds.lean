/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.TwoPoleTransfers
public import TopologyByExample.Cardinals.StandardCompact

/-!
# Size bounds for two-pole extensions

Adding the poles leaves all comparisons with uncountable cardinals
unchanged. A dense set or a basis restricts to one on the original
open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.TwoPoleExtension

open Cardinals

universe u

variable {X : Type u}

/-- Cardinalities coincide after imposing a countable lower bound. -/
theorem card_eq : card (TwoPoleExtension X) = card X := by
  rw [card, card, mk_congr (equivSumBool X), mk_sum, lift_uzero, mk_bool, lift_ofNat]
  apply le_antisymm
  · refine max_le (le_max_left _ _) ?_
    have h : (ℵ₀ : Cardinal) ≤ max ℵ₀ #X := le_max_left _ _
    have ht : (2 : Cardinal.{u}) ≤ ℵ₀ := by simp
    exact (add_le_add (le_max_right _ _) le_rfl).trans_eq (Cardinal.add_eq_left h (ht.trans h))
  exact max_le_max le_rfl le_self_add

/-- Equality to an uncountable cardinal is unchanged. -/
theorem mk_eq_iff {κ : Cardinal} (h : ℵ₀ < κ) : #(TwoPoleExtension X) = κ ↔ #X = κ := by
  have hm (Y : Type u) : card Y = κ ↔ #Y = κ := by
    unfold card
    by_cases hy : ℵ₀ ≤ #Y
    · rw [max_eq_right hy]
    rw [max_eq_left (not_le.mp hy).le]
    exact iff_of_false h.ne ((not_le.mp hy).trans h).ne
  rw [← hm, card_eq, hm]

/-- Bounds by infinite cardinals are unchanged. -/
theorem mk_le_iff {κ : Cardinal} (h : ℵ₀ ≤ κ) : #(TwoPoleExtension X) ≤ κ ↔ #X ≤ κ := by
  rw [← card_le_iff h, card_eq, card_le_iff h]

/-- Strict upper bounds by uncountable cardinals are unchanged. -/
theorem mk_lt_iff {κ : Cardinal} (h : ℵ₀ < κ) : #(TwoPoleExtension X) < κ ↔ #X < κ := by
  rw [lt_iff_le_and_ne, mk_le_iff h.le, Ne, mk_eq_iff h, ← lt_iff_le_and_ne]

variable [TopologicalSpace X]

/-- A continuum bound on weight restricts to the original subspace. -/
theorem weightAtMost (h : WeightAtMostContinuum (TwoPoleExtension X)) :
    WeightAtMostContinuum X :=
  weight_le_continuum_iff.mp ((Standard.weight_le_of_embedding openEmbedding.isEmbedding).trans
    (weight_le_continuum_iff.mpr h))

/-- A continuum bound on density restricts to the original open subspace. -/
theorem densityAtMost (h : density (TwoPoleExtension X) ≤ 𝔠) : density X ≤ 𝔠 := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density (TwoPoleExtension X)
  refine (density_le_iff aleph0_le_continuum).mpr ⟨base ⁻¹' D,
    hd.preimage openEmbedding.isOpenMap, ?_⟩
  rw [← mk_image_eq openEmbedding.injective]
  exact (mk_le_mk_of_subset (image_preimage_subset _ _)).trans (hc.trans h)

end TopologyByExample.TwoPoleExtension
