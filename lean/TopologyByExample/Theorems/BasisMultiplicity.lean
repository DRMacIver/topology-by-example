/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import Mathlib.Tactic.TypeStar

/-!
# Bases with bounded multiplicity

We use the same estimate on the number of sets passing through a point or
meeting a neighbourhood. The index type distinguishes single families from
countable unions of families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Each point belongs to only countably many members of a fixed basis. -/
def HasPointCountableBase (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧ ∀ x : X, {U ∈ B | x ∈ U}.Countable

/-- Each point belongs to only finitely many members of a fixed basis. -/
def HasPointFiniteBase (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧ ∀ x : X, {U ∈ B | x ∈ U}.Finite

/-- A locally finite family forms a basis. -/
def HasLocallyFiniteBase (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    LocallyFinite (fun U : B ↦ (U : Set X))

/-- Each point has a neighbourhood meeting only countably many members of a fixed basis. -/
def HasLocallyCountableBase (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ x : X, ∃ V ∈ 𝓝 x, {U ∈ B | (U ∩ V).Nonempty}.Countable

/-- There is a basis which is a countable union of pairwise disjoint families. -/
def HasSigmaDisjointBase (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set (Set X), (∀ n, (B n).PairwiseDisjoint id) ∧ IsTopologicalBasis (⋃ n, B n)

/-- There is a basis which is a countable union of point-finite families. -/
def HasSigmaPointFiniteBase (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set (Set X), IsTopologicalBasis (⋃ n, B n) ∧
    ∀ (n : ℕ) (x : X), {U ∈ B n | x ∈ U}.Finite

/-- There is a basis which is a countable union of locally countable families. -/
def HasSigmaLocallyCountableBase (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set (Set X), IsTopologicalBasis (⋃ n, B n) ∧
    ∀ (n : ℕ) (x : X), ∃ V ∈ 𝓝 x, {U ∈ B n | (U ∩ V).Nonempty}.Countable

namespace BasisMultiplicity

/-- Where the size of the family is tested. -/
inductive Test where
  /-- Only sets containing the given point matter. -/
  | point
  /-- Count the sets meeting a suitable neighbourhood of the given point. -/
  | neighbourhood

/-- Upper bounds on the number of sets meeting a given set. -/
inductive Bound where
  /-- At most one set. -/
  | one
  /-- Finitely many sets. -/
  | finite
  /-- At most countably many sets. -/
  | countable

/-- The bound holds on the specified set. -/
def Bound.Holds {α : Type*} (b : Bound) (S : Set α) : Prop :=
  match b with
  | .one => S.Subsingleton
  | .finite => S.Finite
  | .countable => S.Countable

variable {α β : Type*} {S : Set α} {T : Set β} {b : Bound} {t : Test}

/-- Any subfamily of the image of a bounded family has the same bound. -/
theorem Bound.Holds.image_subset (h : b.Holds S) (f : α → β) (hs : T ⊆ f '' S) :
    b.Holds T := by
  cases b with
  | one => exact (Set.Subsingleton.image h f).anti hs
  | finite => exact (Set.Finite.image f h).subset hs
  | countable => exact (Set.Countable.image h f).mono hs

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {ι : Type*}

/-- The filter of test sets at a point. -/
def Test.filter (t : Test) (x : X) : Filter X :=
  match t with
  | .point => pure x
  | .neighbourhood => 𝓝 x

/-- The given family obeys a pointwise or local bound. -/
def Limited (t : Test) (b : Bound) (B : Set (Set X)) : Prop :=
  ∀ x, ∃ V ∈ t.filter x, b.Holds {U ∈ B | (U ∩ V).Nonempty}

/-- Existence of a basis assembled from families satisfying the given bound. -/
def HasBase (ι : Type*) (t : Test) (b : Bound) (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : ι → Set (Set X), IsTopologicalBasis (⋃ n, B n) ∧ ∀ n, Limited t b (B n)

/-- A single family is the special case with one index. -/
theorem unit_iff : HasBase Unit t b X ↔
    ∃ B : Set (Set X), IsTopologicalBasis B ∧ Limited t b B := by
  constructor
  · rintro ⟨B, hb, h⟩
    have he : (⋃ i, B i) = B () := by
      rw [show B = fun _ ↦ B () from funext fun i ↦ by cases i; rfl, iUnion_const]
    exact ⟨B (), he ▸ hb, h ()⟩
  · rintro ⟨B, hb, h⟩
    exact ⟨fun _ ↦ B, by rwa [iUnion_const], fun _ ↦ h⟩

/-- For a pointwise bound the singleton suffices. -/
theorem point_iff {B : Set (Set X)} :
    Limited .point b B ↔ ∀ x : X, b.Holds {U ∈ B | x ∈ U} := by
  constructor
  · intro h x
    obtain ⟨V, hv, hm⟩ := h x
    refine hm.image_subset id fun U hU ↦ ⟨U, ⟨hU.1, x, hU.2, hv⟩, rfl⟩
  · intro h x
    exact ⟨{x}, (mem_singleton x : x ∈ ({x} : Set X)), by simpa using h x⟩

/-- The local finite bound agrees with local finiteness of the set-indexed family. -/
theorem locallyFinite_iff {B : Set (Set X)} :
    Limited .neighbourhood .finite B ↔ LocallyFinite (fun U : B ↦ (U : Set X)) := by
  constructor
  · intro h x
    obtain ⟨V, hv, hm⟩ := h x
    refine ⟨V, hv, Set.Finite.of_finite_image ?_ Subtype.val_injective.injOn⟩
    exact (show {U ∈ B | (U ∩ V).Nonempty}.Finite from hm).subset
      (by rintro _ ⟨U, hu, rfl⟩; exact ⟨U.property, hu⟩)
  · intro h x
    obtain ⟨V, hv, hm⟩ := h x
    refine ⟨V, hv, (hm.image Subtype.val).subset ?_⟩
    exact fun U hU ↦ ⟨⟨U, hU.1⟩, hU.2, rfl⟩

/-- The pointwise bound of one agrees with pairwise disjointness. -/
theorem disjoint_iff {B : Set (Set X)} :
    Limited .point .one B ↔ B.PairwiseDisjoint id := by
  rw [point_iff]
  constructor
  · intro h U hu V hv hne
    exact disjoint_left.mpr fun x hx hy ↦ hne
      ((show {W ∈ B | x ∈ W}.Subsingleton from h x) ⟨hu, hx⟩ ⟨hv, hy⟩)
  · intro h x
    change {U ∈ B | x ∈ U}.Subsingleton
    exact fun _ hu _ hv ↦ by_contra fun hne ↦
      disjoint_left.mp (h hu.1 hv.1 hne) hu.2 hv.2

/-- Point-countable bases use one family. -/
theorem pointCountable : HasPointCountableBase X ↔ HasBase Unit .point .countable X := by
  simp only [unit_iff, point_iff, HasPointCountableBase, Bound.Holds]

/-- Point-finite bases use one family. -/
theorem pointFinite : HasPointFiniteBase X ↔ HasBase Unit .point .finite X := by
  simp only [unit_iff, point_iff, HasPointFiniteBase, Bound.Holds]

/-- Locally finite bases use one family. -/
theorem locallyFinite : HasLocallyFiniteBase X ↔ HasBase Unit .neighbourhood .finite X := by
  simp only [unit_iff, locallyFinite_iff, HasLocallyFiniteBase]

/-- Locally countable bases use one family. -/
theorem locallyCountable : HasLocallyCountableBase X ↔
    HasBase Unit .neighbourhood .countable X := by
  rw [unit_iff]
  rfl

/-- σ-disjoint bases use countably many disjoint families. -/
theorem sigmaDisjoint : HasSigmaDisjointBase X ↔ HasBase ℕ .point .one X := by
  simp only [HasBase, disjoint_iff, HasSigmaDisjointBase, and_comm]

/-- σ-point-finite bases use countably many point-finite families. -/
theorem sigmaPointFinite : HasSigmaPointFiniteBase X ↔ HasBase ℕ .point .finite X := by
  simp only [HasBase, point_iff, HasSigmaPointFiniteBase, Bound.Holds]

/-- σ-locally countable bases use countably many locally countable families. -/
theorem sigmaLocallyCountable : HasSigmaLocallyCountableBase X ↔
    HasBase ℕ .neighbourhood .countable X := Iff.rfl

/-- σ-locally finite bases use countably many locally finite families. -/
theorem sigmaLocallyFinite : SigmaLocallyFiniteBase X ↔
    HasBase ℕ .neighbourhood .finite X := by
  simp only [HasBase, locallyFinite_iff]
  exact ⟨fun h ↦ h.exists_basis, fun h ↦ ⟨h⟩⟩

/-- A continuous map pulls a limited family back to another such family. -/
theorem Limited.preimage {f : X → Y} (hf : Continuous f) {B : Set (Set Y)}
    (h : Limited t b B) : Limited t b (Set.preimage f '' B) := by
  intro x
  obtain ⟨V, hv, hm⟩ := h (f x)
  refine ⟨f ⁻¹' V, ?_, hm.image_subset (Set.preimage f) ?_⟩
  · cases t with
    | point => exact hv
    | neighbourhood => exact hf.continuousAt.preimage_mem_nhds hv
  · rintro _ ⟨⟨U, hu, rfl⟩, y, hy, h'y⟩
    exact ⟨U, ⟨hu, f y, hy, h'y⟩, rfl⟩

/-- Bases with bounded multiplicities pull back along inducing maps. -/
theorem HasBase.of_isInducing {f : X → Y} (hf : IsInducing f) (h : HasBase ι t b Y) :
    HasBase ι t b X := by
  obtain ⟨B, hb, h⟩ := h
  refine ⟨fun i ↦ Set.preimage f '' B i, ?_, fun i ↦ (h i).preimage hf.continuous⟩
  simpa only [image_iUnion] using hf.isTopologicalBasis hb

/-- A surjective inducing map has an inducing section. -/
theorem induced_iff {f : X → Y} (hf : IsInducing f) (hs : Function.Surjective f) :
    HasBase ι t b X ↔ HasBase ι t b Y := by
  refine ⟨fun h ↦ ?_, HasBase.of_isInducing hf⟩
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  have hi : IsInducing g := hf.of_comp_iff.mp (by
    rw [show f ∘ g = id from funext hg]
    exact IsInducing.id)
  exact h.of_isInducing hi

end BasisMultiplicity

end TopologyByExample
