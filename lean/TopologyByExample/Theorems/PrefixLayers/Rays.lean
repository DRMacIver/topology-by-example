/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Sizes
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Order.Separable

/-!
# Countability of monotone subsequences in hereditarily Lindelöf lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

open Cardinal WeakPPoints

/-- The well-ordered index type of length ω₁. -/
abbrev Stage := Index (ℵ₁ : Cardinal.{0})

theorem countable_before (i : Stage) : (Iic i).Countable :=
  le_aleph0_iff_set_countable.mp
    (lt_aleph_one_iff.mp (mk_closed_initial aleph0_lt_aleph_one.le i))

/-- No family of open sets can cut out all strict initial segments
of an uncountable sequence in a hereditarily Lindelöf space. -/
theorem countable_of_segments [HereditarilyLindelofSpace K] (T : Set Stage) (x : Stage → K)
    (R : Stage → Set K) (ho : ∀ i, IsOpen (R i))
    (h : ∀ i ∈ T, ∀ j ∈ T, x i ∈ R j ↔ i < j) : T.Countable := by
  obtain ⟨D, hd, he⟩ := eq_open_union_countable (fun i : T ↦ R i) fun i ↦ ho i
  by_cases hb : ∃ j, T ⊆ Iic j
  · obtain ⟨j, hj⟩ := hb
    exact (countable_before j).mono hj
  apply (hd.biUnion fun i _ ↦ countable_before i.val).mono
  intro i hi
  obtain ⟨j, hj, hij⟩ := not_subset.mp (show ¬T ⊆ Iic i from fun h' ↦ hb ⟨i, h'⟩)
  have hx : x i ∈ ⋃ j : T, R j :=
    mem_iUnion.mpr ⟨⟨j, hj⟩, (h i hi j hj).mpr (lt_of_not_ge hij)⟩
  rw [← he] at hx
  obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨j, hj, ((h i hi j j.property).mp hx).le⟩

variable [LinearOrder K] [OrderTopology K] [HereditarilyLindelofSpace K]

/-- Each point lies in only countably many convex neighbourhoods
chosen to omit all the earlier centres. -/
theorem countable_across (x : Stage → K) (U : Stage → Set K)
    (hc : ∀ i, (U i).OrdConnected) (hx : ∀ i, x i ∈ U i)
    (ha : ∀ i j, i < j → x i ∉ U j) (y : K) : {i | y ∈ U i}.Countable := by
  have left : {i | y ∈ U i ∧ x i ≤ y}.Countable := by
    apply countable_of_segments _ x (fun j ↦ Iio (x j)) (fun _ ↦ isOpen_Iio)
    have hm : StrictMonoOn x {i | y ∈ U i ∧ x i ≤ y} := fun i hi j hj h ↦
      lt_of_not_ge fun he ↦ ha i j h ((hc j).out (hx j) hj.1 ⟨he, hi.2⟩)
    exact fun _ hi _ hj ↦ hm.lt_iff_lt hi hj
  have right : {i | y ∈ U i ∧ y ≤ x i}.Countable := by
    apply countable_of_segments _ x (fun j ↦ Ioi (x j)) (fun _ ↦ isOpen_Ioi)
    have hm : StrictAntiOn x {i | y ∈ U i ∧ y ≤ x i} := fun i hi j hj h ↦
      lt_of_not_ge fun he ↦ ha i j h ((hc j).out hj.1 (hx j) ⟨hi.2, he⟩)
    exact fun _ hi _ hj ↦ hm.lt_iff_gt hj hi
  exact (left.union right).mono fun i hi ↦
    (le_total (x i) y).imp (fun h ↦ ⟨hi, h⟩) fun h ↦ ⟨hi, h⟩

end

end TopologyByExample.PrefixLayers
