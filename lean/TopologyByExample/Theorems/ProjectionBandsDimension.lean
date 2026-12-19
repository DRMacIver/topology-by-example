/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFilterTopology
import all TopologyByExample.Theorems.ProjectionTagTopology
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PiBases

/-!
# Dimension and local properties of a star with bands

One can refine a cover separately on the full arms and discard the
attachment point from the refinements, retaining just one original
member at the centre. A dense part of each arm is open in the star,
so a single arm suffices for local π-bases and Baire category tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.Bands

open Space PolishSpaces

variable {X : Type} [TopologicalSpace X] {a : OmegaOne → Arm X}

private theorem on_arm (z : Space a) : ∃ i x, arm i x = z := by
  cases z with
  | hub =>
    let i := Classical.arbitrary OmegaOne
    exact ⟨i, _, arm_root i⟩
  | pt i y => exact ⟨i, y.val, arm_ne i y.prop⟩

variable [T1Space X]

/-- Adding one member for the centre costs at most one extra overlap. -/
theorem dim [FiniteDimensionalSpace X] : FiniteDimensionalSpace (Space a) := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  refine ⟨n + 1, fun m U hu hc ↦ ?_⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ hub : hub ∈ ⋃ j, U j)
  choose V ho hs hv hb using fun i ↦ hn m (fun j ↦ arm i ⁻¹' U j)
    (fun j ↦ (hu j).preimage (continuous_arm i)) (by rw [← preimage_iUnion, hc, preimage_univ])
  let W (j : Fin m) := if j = k then U j else ⋃ i, arm i '' (V i j \ {(a i).o})
  refine ⟨W, fun j ↦ ?_, fun j ↦ ?_, eq_univ_of_forall (fun z ↦ ?_), fun z ↦ ?_⟩
  · unfold W
    split
    · exact hu j
    exact isOpen_iUnion fun i ↦ open_arm i ((ho i j).sdiff isClosed_singleton) (by simp)
  · unfold W
    split
    · exact Subset.rfl
    exact iUnion_subset fun i ↦ image_subset_iff.mpr (sdiff_subset.trans (hs i j))
  · obtain ⟨i, x, rfl⟩ := on_arm z
    by_cases h : x = (a i).o
    · subst x
      exact mem_iUnion.mpr ⟨k, by simpa only [W, arm_root, ↓reduceIte] using hk⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ j, V i j by rw [hv i]; trivial)
    refine mem_iUnion.mpr ⟨j, ?_⟩
    unfold W
    split
    · exact hs i j hj
    exact mem_iUnion.mpr ⟨i, x, ⟨hj, h⟩, rfl⟩
  obtain ⟨i, x, rfl⟩ := on_arm z
  have hsub : {j | arm i x ∈ W j} ⊆ insert k {j | x ∈ V i j} := by
    intro j hj
    by_cases h : j = k
    · exact .inl h
    change arm i x ∈ W j at hj
    rw [show W j = _ from ite_eq_right h] at hj
    obtain ⟨l, y, ⟨hy, hne⟩, he⟩ := mem_iUnion.mp hj
    obtain ⟨rfl, rfl⟩ := arm_inj hne he
    exact .inr hy
  exact (ncard_le_ncard hsub).trans
    ((ncard_insert_le _ _).trans (Nat.add_le_add_right (hb i x) 1))

/-- A discrete sum of the full arms contains the punctured star. -/
theorem countableDim [CountableDimensionalSpace X] : CountableDimensionalSpace (Space a) := by
  have : CountableDimensionalSpace (WithDiscreteTopology OmegaOne) :=
    zeroDimensional_countableDimensional
  have : CountableDimensionalSpace (WithDiscreteTopology OmegaOne × X) := prod_countableDimensional
  refine (countableDimensional_iff_of_extra_point away_open.isEmbedding hub cover).mpr ?_
  exact countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

omit [T1Space X] in
private theorem dense_puncture (i : OmegaOne) : Dense ({(a i).o}ᶜ : Set X) := by
  refine (a i).dense.mono ?_
  intro x hx he
  change x = (a i).o at he
  subst x
  exact (height_root (a := a) i).not_gt hx

/-- Even at the centre a π-base can be taken from just one arm. -/
theorem pi [FirstCountableTopology X] : CountablePiCharacter (Space a) := by
  have := CountablePiCharacter.of_first (X := X)
  constructor
  intro z
  obtain ⟨i, x, rfl⟩ := on_arm z
  exact Tag.pi_at (continuous_arm i) (a i).o (dense_puncture i) (fun _ ↦ open_arm i) x

/-- Test a countable intersection of open dense sets on an arm. -/
theorem baire [BaireSpace X] : BaireSpace (Space a) := by
  refine ⟨fun V hv hd ↦ dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨z, hz⟩
  obtain ⟨i, x, rfl⟩ := on_arm z
  exact Tag.hits (continuous_arm i) (a i).o (dense_puncture i) (fun _ ↦ open_arm i) hv hd hu hz

end TopologyByExample.IndependentProjection.Bands
