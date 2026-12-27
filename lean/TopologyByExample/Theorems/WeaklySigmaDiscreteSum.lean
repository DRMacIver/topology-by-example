/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# Closed sums of weakly σ-discrete spaces

The closure of a layer can meet earlier layers and the layer itself.
A pairing function monotone in each argument gives a useful enumeration
of doubly indexed layers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeaklySigmaDiscreteSpace
variable {X : Type*} [TopologicalSpace X]

/-- Closed initial segments amount to a bound on the closure of each layer. -/
theorem initial_closed_iff (D : ℕ → Set X) :
    (∀ n, IsClosed (⋃ i < n, D i)) ↔ ∀ n, closure (D n) ⊆ ⋃ i ≤ n, D i := by
  constructor
  · intro h n
    exact closure_minimal (subset_iUnion₂_of_subset n le_rfl Subset.rfl)
      (by simpa only [Nat.lt_succ_iff] using h (n + 1))
  intro h n
  rw [← closure_subset_iff_isClosed]
  refine ((finite_Iio n).closure_biUnion D).subset.trans ?_
  refine iUnion₂_subset fun i hi ↦ (h i).trans ?_
  exact iUnion₂_subset fun j hj ↦ subset_iUnion₂_of_subset j (lt_of_le_of_lt hj hi) Subset.rfl

/-- Enumerate a double sequence of discrete pieces ordered by both coordinates. -/
theorem of_layers (D : ℕ → ℕ → Set X) (hd : ∀ i j, IsDiscrete (D i j))
    (hc : ∀ i j, closure (D i j) ⊆ ⋃ a ≤ i, ⋃ b ≤ j, D a b)
    (he : (⋃ i, ⋃ j, D i j) = univ) : WeaklySigmaDiscreteSpace X := by
  refine ⟨fun n ↦ D n.unpair.1 n.unpair.2, fun _ ↦ hd _ _,
    (initial_closed_iff _).mpr (fun n ↦ (hc _ _).trans ?_), (Set.iUnion_unpair D).trans he⟩
  refine iUnion₂_subset fun i hi ↦ iUnion₂_subset fun j hj ↦ ?_
  have hl : StrictMono (fun a ↦ Nat.pair a j) := fun _ _ h ↦ Nat.pair_lt_pair_left j h
  have hr : StrictMono (Nat.pair n.unpair.1) := fun _ _ h ↦ Nat.pair_lt_pair_right _ h
  have hij : Nat.pair i j ≤ n := calc
    _ ≤ Nat.pair n.unpair.1 j := hl.monotone hi
    _ ≤ Nat.pair n.unpair.1 n.unpair.2 := hr.monotone hj
    _ = n := Nat.pair_unpair n
  exact subset_iUnion₂_of_subset (Nat.pair i j) hij (by rw [Nat.unpair_pair])

/-- Weak σ-discreteness is preserved under countable closed unions. -/
theorem of_closed_iUnion (F : ℕ → Set X) (hf : ∀ n, IsClosed (F n))
    (hw : ∀ n, WeaklySigmaDiscreteSpace (F n)) (he : (⋃ n, F n) = univ) :
    WeaklySigmaDiscreteSpace X := by
  choose D hd hc hcov using fun n ↦ (hw n).out
  refine of_layers (fun i j ↦ Subtype.val '' D i j) (fun i j ↦
    (hd i j).image IsInducing.subtypeVal) (fun i j ↦ ?_) ?_
  · rw [(hf i).isClosedEmbedding_subtypeVal.closure_image_eq]
    refine subset_iUnion₂_of_subset i le_rfl ?_
    exact (image_mono ((initial_closed_iff _).mp (hc i) j)).trans (by rw [image_iUnion₂])
  simp only [← image_iUnion, hcov, image_univ, Subtype.range_coe, he]

end TopologyByExample.WeaklySigmaDiscreteSpace
