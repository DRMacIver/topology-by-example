/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalTreeReading
public import TopologyByExample.Theorems.ExtremalTreeSequences

/-!
# Large countably compact normal subspaces of F-spaces

Every infinite countably compact normal Hausdorff F-space has cardinality at
least two to the pseudointersection number. More generally one can use any
infinite cardinal at most the continuum such that every smaller subset of
Cantor space is a Q-set. We also obtain the lower bound for normal countably
compact subspaces of extremally disconnected Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremalTree

open Cardinal CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] {K : Set X}

/-- The counting argument only needs a well-ordered family of reals whose closed
initial segments are Q-sets. -/
theorem power_le_of_qSubsets [NormalSpace X] [CountablyCompactSpace X]
    {x : ℕ → X} (hx : Separates x) {I : Type} [LinearOrder I] [WellFoundedLT I]
    (e : I ↪ (ℕ → Bool)) (hq : ∀ i, IsQSubset (e '' Iic i)) :
    lift.{u} (2 ^ #I) ≤ #X := by
  obtain ⟨c⟩ := coding_of_qSubsets e hq
  exact power_le_of_sequence c hx

/-- The bound applies to every infinite cardinal up to the continuum for which all
smaller sets of reals are Q-sets. -/
theorem power_le_of_small_qSubsets [NormalSpace X] [CountablyCompactSpace X]
    {x : ℕ → X} (hx : Separates x) {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hc : κ ≤ 𝔠)
    (hq : ∀ Q : Set (ℕ → Bool), #Q < κ → IsQSubset Q) :
    lift.{u} (2 ^ κ) ≤ #X := by
  obtain ⟨c⟩ := coding_of_small_qSubsets hk hc hq
  simpa only [mk_ord_toType] using power_le_of_sequence c hx

/-- The pseudointersection number is always an admissible height. -/
theorem power_p_le_of_subspace [NormalSpace K] (hk : IsCountablyCompact K)
    (h : ∃ x : ℕ → X, (∀ n, x n ∈ K) ∧ Separates x) :
    lift.{u} (2 ^ pseudoIntersectionNumber) ≤ #K := by
  obtain ⟨c⟩ := coding_of_small_qSubsets
    ((aleph0_le_aleph 1).trans aleph_one_le_pseudoIntersectionNumber)
    pseudoIntersectionNumber_le_continuum (fun _ ↦ isQSubset_of_lt_pseudoIntersectionNumber)
  simpa only [mk_ord_toType] using power_le_of_subspace c hk h

/-- Any infinite countably compact normal subspace of a functionally Hausdorff
F-space has at least two to the pseudointersection number many points. -/
theorem power_p_le_of_fSpace [FunctionallyHausdorffSpace X] [FSpace X]
    [NormalSpace K] (hk : IsCountablyCompact K) (hi : K.Infinite) :
    lift.{u} (2 ^ pseudoIntersectionNumber) ≤ #K :=
  power_p_le_of_subspace hk (sequence_of_fSpace hk hi)

/-- The same lower bound holds for a normal subspace of an extremally disconnected
Hausdorff space, without regularity of the ambient space. -/
theorem power_p_le_of_extremallyDisconnected [T2Space X] [ExtremallyDisconnected X]
    [NormalSpace K] (hk : IsCountablyCompact K) (hi : K.Infinite) :
    lift.{u} (2 ^ pseudoIntersectionNumber) ≤ #K :=
  power_p_le_of_subspace hk (sequence_of_extremallyDisconnected hk hi)

variable [T2Space X] [NormalSpace X] [CountablyCompactSpace X] [FSpace X]

/-- The lower bound for infinite normal countably compact Hausdorff F-spaces. -/
theorem power_p_le [Infinite X] : lift.{u} (2 ^ pseudoIntersectionNumber) ≤ #X := by
  obtain ⟨x, -, hx⟩ := sequence_of_fSpace
    (isClosed_univ (X := X)).isCountablyCompact infinite_univ
  exact power_le_of_small_qSubsets hx
    ((aleph0_le_aleph 1).trans aleph_one_le_pseudoIntersectionNumber)
    pseudoIntersectionNumber_le_continuum (fun _ ↦ isQSubset_of_lt_pseudoIntersectionNumber)

/-- In particular the cardinality is at least the power of aleph one. -/
theorem power_aleph_one_le [Infinite X] : 2 ^ ℵ₁ ≤ #X := by
  have h := lift_le.mpr (power_le_power_left (a := 2) two_ne_zero
    aleph_one_le_pseudoIntersectionNumber)
  rw [lift_power, lift_ofNat, lift_aleph, Ordinal.lift_one] at h
  exact h.trans power_p_le

end TopologyByExample.ExtremalTree
