/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.RealImage
public import TopologyByExample.Theorems.AlphaCp.Selections
public import TopologyByExample.Theorems.AlphaBranch.Grid
public import TopologyByExample.Theorems.AlphaBranch.Inheritance
public import TopologyByExample.Theorems.AlphaBranch.Detection
import TopologyByExample.Theorems.HurewiczSelection

/-!
# From pointwise convergence to compactified branches

The α₁ property of a compactified branch family and that of the
pointwise function space on its labels are identical. Between that
common property and α₂ on the compactum lie open γ-selection, α₂
on the function space, and α₂ on all continuous relabellings.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Branch

open SelectionPrinciples PointwiseFunctionSpace Ellentuck PsiPartitions Orthogonal

variable {T : Set Bits}

/-- Two geometrically different tests for QN on a set of labels. -/
theorem one_iff_qn_labels :
    Space .one (branches T).compactum ↔ QN T :=
  one_iff_borel.trans qn_iff_borel_bounded.symm

/-- Both spaces have the same two upper properties. -/
theorem common_upper :
    List.TFAE [Space .one (branches T).compactum, Space .half (branches T).compactum,
      Space .one (PointwiseFunctionSpace T ℝ), Space .half (PointwiseFunctionSpace T ℝ),
      QN T] := by
  have cp := (alpha_profile (X := T) (Y := ℝ) (.inr (strong_cantor_subspace T))).1
  tfae_have 2 ↔ 1 := half_iff_one
  tfae_have 1 ↔ 5 := one_iff_qn_labels
  tfae_have 3 ↔ 5 := one_iff_qn
  tfae_have 4 ↔ 5 := cp.out 2 3
  tfae_finish

/-- The first property for Boolean functions is tested by compactified
branches of all Cantor images of the domain. -/
theorem bool_iff_branches {X : Type*} [TopologicalSpace X] :
    Space .one (PointwiseFunctionSpace X Bool) ↔
      ∀ g : X → Bits, Continuous g → Space .one (branches (range g)).compactum := by
  rw [bool_iff_cantor]
  exact forall_congr' fun _ ↦ imp_congr_right fun _ ↦
    one_iff_qn.trans one_iff_qn_labels.symm

/-- The first branch property implies single γ-selection on the label space. -/
theorem single_of_one (h : Space .one (branches T).compactum) :
    SOne (gammaCovers T) (gammaCovers T) := by
  apply two_closed_iff_single.mp
  intro A ha
  let := Orthogonal.topology (range A)
  apply one_two
  exact one_iff_uniform_borel.mp h A (fun m ↦ by
    rw [← BorelSpace.measurable_eq (α := T)]
    exact (ha m).measurableSet)

/-- The implication holds on all subspaces at once. -/
theorem hereditary_single_of_qn (h : QN T) :
    ∀ D ⊆ T, SOne (gammaCovers D) (gammaCovers D) :=
  fun _ hd ↦ single_of_one (one_subfamily (one_iff_qn_labels.mpr h) hd)

/-- A universal test with the branch family after every continuous
change of labels. The change of labels can identify points. -/
@[expose] def ImageTwo (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ g : X → Bits, Continuous g → Space .two (branches (range g)).compactum

/-- The second Boolean property controls even the relabelled compacta. -/
theorem imageTwo_of_bool {X : Type*} [TopologicalSpace X]
    (h : Space .two (PointwiseFunctionSpace X Bool)) : ImageTwo X := by
  intro g hg
  let A := branches (range g)
  have ht := (clopen_iff_bool .two).mpr h (A.trace ∘ rangeFactorization g)
    fun m ↦ (clopen_trace m).preimage hg.rangeFactorization
  rw [range_comp, rangeFactorization_surjective.range_eq, image_univ] at ht
  exact (Psi.space_iff_selects A.almostDisjoint (converges_iff _)).mpr (space_iff_zero.mp ht)

/-- Quasinormal convergence on subsequences suffices. -/
theorem imageTwo_of_wqn {X : Type*} [TopologicalSpace X] (h : wQN X) : ImageTwo X :=
  imageTwo_of_bool (two_of_wqn h)

/-- Every homeomorphic relabelling is in particular an image. -/
theorem ImageTwo.homeomorphic (h : ImageTwo T) (Y : Set Bits) (e : T ≃ₜ Y) :
    Space .two (branches Y).compactum := by
  have hg := h _ (continuous_subtypeVal.comp e.continuous)
  rwa [range_comp, e.surjective.range_eq, image_univ, Subtype.range_coe] at hg

/-- Retain the original labels. -/
theorem ImageTwo.two (h : ImageTwo T) : Space .two (branches T).compactum :=
  h.homeomorphic T (.refl _)

/-- Continuous stability forces the Hurewicz property on the labels. -/
theorem ImageTwo.hurewicz (h : ImageTwo T) : Hurewicz T :=
  hurewicz_of_homeomorphic_two h.homeomorphic

/-- Hurewicz selection accounts for the missing labels in every image.
The remaining tests involve only first differences from labels
actually present in the image. -/
theorem imageTwo_iff :
    ImageTwo T ↔ Hurewicz T ∧ ∀ g : T → Bits, Continuous g → SelectsDepartures (range g) := by
  refine ⟨fun h ↦ ⟨h.hurewicz, fun g hg ↦ selectsDepartures_of_two (h g hg)⟩, ?_⟩
  rintro ⟨hh, he⟩ g hg
  exact (two_iff_selectsDepartures (hh.image hg.rangeFactorization
    rangeFactorization_surjective)).mpr (he g hg)

/-- The intervening implications between the shared upper tier and α₂
on compactified branches. -/
theorem chain (T : Set Bits) :
    (QN T → SOne (gammaCovers T) (gammaCovers T)) ∧
    (SOne (gammaCovers T) (gammaCovers T) → wQN T) ∧
    (wQN T → ImageTwo T) ∧
    (ImageTwo T → Space .two (branches T).compactum) := by
  have := strong_cantor_subspace T
  exact ⟨fun h ↦ single_of_one (one_iff_qn_labels.mpr h), wqn_of_single, imageTwo_of_wqn,
    ImageTwo.two⟩

end TopologyByExample.Alpha.Branch
