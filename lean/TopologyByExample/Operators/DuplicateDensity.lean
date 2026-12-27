/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.VolterraSpaces
import Mathlib.Tactic.TypeStar

/-!
# Finite opens in Alexandroff duplicates

Open sets avoiding the entire outer copy locally contain inner copies
of finite open sets. For countable intersections take the corresponding
local intersections of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AlexandroffDuplicate
variable {X : Type*} [TopologicalSpace X]

private theorem approximate {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W)
    {x : X} (hx : inner x ∈ W) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      (∀ y ∈ U, inner y ∈ W) ∧ {y ∈ U | outer y ∉ W}.Finite := by
  change GenerateOpen (generators X) W at hw
  induction hw with
  | basic W h =>
    rcases h with (⟨U, hu, rfl⟩ | ⟨z, rfl⟩) | ⟨z, rfl⟩
    · exact ⟨U, hu, hx, fun _ hy ↦ hy, finite_empty.subset fun _ hy ↦ (hy.2 hy.1).elim⟩
    · exact (inner_ne_outer _ _ hx).elim
    refine ⟨univ, isOpen_univ, trivial, fun _ _ ↦ inner_ne_outer _ _,
      (finite_singleton z).subset fun y hy ↦ ?_⟩
    exact outer_inj.mp (of_not_not hy.2)
  | univ =>
    exact ⟨univ, isOpen_univ, trivial, fun _ _ ↦ trivial,
      finite_empty.subset fun _ hy ↦ (hy.2 trivial).elim⟩
  | inter A B _ _ ha hb =>
    obtain ⟨U, hu, hxu, hi, hf⟩ := ha hx.1
    obtain ⟨V, hv, hxv, hj, hg⟩ := hb hx.2
    refine ⟨U ∩ V, hu.inter hv, ⟨hxu, hxv⟩, fun y hy ↦ ⟨hi y hy.1, hj y hy.2⟩,
      (hf.union hg).subset ?_⟩
    rintro y ⟨⟨hy, hz⟩, hn⟩
    by_cases h : outer y ∈ A
    · exact Or.inr ⟨hz, fun k ↦ hn ⟨h, k⟩⟩
    exact Or.inl ⟨hy, h⟩
  | sUnion S _ ih =>
    obtain ⟨W, hw, hx⟩ := hx
    obtain ⟨U, hu, hxu, hi, hf⟩ := ih W hw hx
    exact ⟨U, hu, hxu, fun y hy ↦ mem_sUnion.mpr ⟨_, hw, hi y hy⟩,
      hf.subset fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (mem_sUnion.mpr ⟨_, hw, h'⟩)⟩⟩

omit [TopologicalSpace X] in
private theorem inner_eq (A : Set X) : inner '' A =
    fst ⁻¹' A ∩ ⋂ x ∈ A, {outer x}ᶜ := by
  ext z
  induction z using AlexandroffDuplicate.induction with
  | inner y => simp
  | outer y =>
    refine iff_of_false ?_ ?_
    · rintro ⟨x, -, h⟩
      exact inner_ne_outer _ _ h
    exact fun h ↦ mem_iInter₂.mp h.2 y h.1 rfl

/-- A finite open set gives an open set of inner points. -/
theorem isOpen_inner_image {A : Set X} (ha : IsOpen A) (hf : A.Finite) :
    IsOpen (inner '' A) := by
  rw [inner_eq]
  exact (isOpen_fst_preimage ha).inter (hf.isOpen_biInter fun _ _ ↦
    isOpen_compl_singleton_outer _)

private theorem finite_inside {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W)
    (hn : W.Nonempty) (ho : ∀ y, outer y ∉ W) :
    ∃ U : Set X, IsOpen U ∧ U.Finite ∧ U.Nonempty ∧ inner '' U ⊆ W := by
  obtain ⟨z, hz⟩ := hn
  induction z using AlexandroffDuplicate.induction with
  | inner x =>
    obtain ⟨U, hu, hx, hi, hf⟩ := approximate hw hz
    exact ⟨U, hu, hf.subset fun _ h ↦ ⟨h, ho _⟩, ⟨x, hx⟩,
      image_subset_iff.mpr fun y hy ↦ hi y hy⟩
  | outer x => exact (ho x hz).elim

/-- The obstruction to dense isolation is a nonempty finite open set without
an isolated point in the original space. -/
theorem denseIsolated_iff : DenseIsolatedPoints (AlexandroffDuplicate X) ↔
    ∀ U : Set X, IsOpen U → U.Finite → U.Nonempty → ∃ x ∈ U, IsOpen ({x} : Set X) := by
  rw [DenseIsolatedPoints.iff]
  constructor
  · intro h U hu hf hn
    obtain ⟨_, ⟨x, hx, rfl⟩, ho⟩ := h _ (isOpen_inner_image hu hf) (hn.image _)
    have he : inner ⁻¹' {inner x} = ({x} : Set X) := by ext; simp
    exact ⟨x, hx, by rw [← he]; exact ho.preimage continuous_inner⟩
  intro h W hw hn
  by_cases ho : ∃ y, outer y ∈ W
  · obtain ⟨y, hy⟩ := ho
    exact ⟨_, hy, isOpen_singleton_outer y⟩
  obtain ⟨U, hu, hf, hnu, hs⟩ := finite_inside hw hn (not_exists.mp ho)
  obtain ⟨x, hx, hox⟩ := h U hu hf hnu
  exact ⟨inner x, hs (mem_image_of_mem _ hx), by
    simpa only [image_singleton] using isOpen_inner_image hox (finite_singleton x)⟩

/-- For a T₀ base all finite nonempty opens contain isolated points. -/
theorem denseIsolated_of_t0 [T0Space X] : DenseIsolatedPoints (AlexandroffDuplicate X) :=
  denseIsolated_iff.mpr fun _ hu hf hn ↦ exists_isOpen_singleton_of_isOpen_finite hf hn hu


/-- The inner image of a countable Gδ is Gδ. -/
theorem isGδ_inner_image {A : Set X} (ha : IsGδ A) (hc : A.Countable) :
    IsGδ (inner '' A) := by
  rw [inner_eq]
  exact (ha.preimage continuous_fst).inter
    (IsGδ.biInter_of_isOpen hc fun _ _ ↦ isOpen_compl_singleton_outer _)

/-- A nonempty Gδ avoiding the outer copy contains the inner image of some
nonempty countable Gδ. -/
theorem countable_piece {W : Set (AlexandroffDuplicate X)} (hw : IsGδ W)
    (hn : W.Nonempty) (ho : ∀ y, outer y ∉ W) :
    ∃ A : Set X, IsGδ A ∧ A.Countable ∧ A.Nonempty ∧ inner '' A ⊆ W := by
  obtain ⟨z, hz⟩ := hn
  induction z using AlexandroffDuplicate.induction with
  | outer y => exact (ho y hz).elim
  | inner x =>
    obtain ⟨V, hv, rfl⟩ := hw.eq_iInter_nat
    choose U hu hx hi hf using fun n ↦ approximate (hv n) (mem_iInter.mp hz n)
    refine ⟨⋂ n, U n, IsGδ.iInter_of_isOpen hu,
      (countable_iUnion fun n ↦ (hf n).countable).mono ?_, ⟨x, mem_iInter.mpr hx⟩,
      image_subset_iff.mpr fun y hy ↦ mem_iInter.mpr fun n ↦ hi n _ (mem_iInter.mp hy n)⟩
    intro y hy
    by_contra hh
    exact ho y (mem_iInter.mpr fun n ↦ by_contra fun h ↦ hh
      (mem_iUnion.mpr ⟨n, mem_iInter.mp hy n, h⟩))

/-- The almost P criterion for an Alexandroff duplicate without separation assumptions. -/
theorem almostP_iff : AlmostPSpace (AlexandroffDuplicate X) ↔
    ∀ A : Set X, IsGδ A → A.Countable → A.Nonempty →
      ∃ U : Set X, IsOpen U ∧ U.Finite ∧ U.Nonempty ∧ U ⊆ A := by
  constructor
  · intro h A ha hc hn
    have ho (y : X) : outer y ∉ interior (inner '' A) := by
      intro hy
      obtain ⟨z, -, he⟩ := interior_subset hy
      exact inner_ne_outer z y he
    obtain ⟨U, hu, hf, hne, hs⟩ := finite_inside isOpen_interior
      (h _ (isGδ_inner_image ha hc) (hn.image _)) ho
    refine ⟨U, hu, hf, hne, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, he⟩ := interior_subset (hs (mem_image_of_mem _ hx))
    exact (inner_inj.mp he) ▸ hy
  intro h W hw hn
  by_cases ho : ∃ y, outer y ∈ W
  · obtain ⟨y, hy⟩ := ho
    exact ⟨_, interior_maximal (singleton_subset_iff.mpr hy) (isOpen_singleton_outer y) rfl⟩
  obtain ⟨A, ha, hc, hne, hs⟩ := countable_piece hw hn (not_exists.mp ho)
  obtain ⟨U, hu, hf, hnu, hus⟩ := h _ ha hc hne
  exact (hnu.image inner).mono (interior_maximal ((image_mono hus).trans hs)
    (isOpen_inner_image hu hf))

/-- Every Gδ singleton of the base is open if the duplicate is almost P. -/
theorem open_of_gdelta (h : AlmostPSpace (AlexandroffDuplicate X)) {x : X}
    (hx : IsGδ ({x} : Set X)) : IsOpen ({x} : Set X) := by
  obtain ⟨U, hu, -, ⟨y, hy⟩, hs⟩ := almostP_iff.mp h _ hx (countable_singleton x)
    (singleton_nonempty x)
  have he : y = x := hs hy
  rwa [← Subset.antisymm hs (singleton_subset_iff.mpr (he ▸ hy))]

/-- Over a T₁ base the Gδ singletons suffice to detect the almost P property. -/
theorem almostP_iff_t1 [T1Space X] : AlmostPSpace (AlexandroffDuplicate X) ↔
    ∀ x : X, IsGδ ({x} : Set X) → IsOpen ({x} : Set X) := by
  refine ⟨fun h _ ↦ open_of_gdelta h, fun h ↦ almostP_iff.mpr ?_⟩
  rintro A ha hc ⟨x, hx⟩
  refine ⟨{x}, h x ?_, finite_singleton x, singleton_nonempty x, singleton_subset_iff.mpr hx⟩
  rw [show ({x} : Set X) = A ∩ ⋂ y ∈ A \ {x}, {y}ᶜ by ext; simp; grind]
  exact ha.inter (IsGδ.biInter_of_isOpen (hc.mono sdiff_subset)
    fun _ _ ↦ isClosed_singleton.isOpen_compl)

/-- If all points of the base are Gδ, an almost P duplicate forces discreteness. -/
theorem discrete_of_almostP (h : AlmostPSpace (AlexandroffDuplicate X))
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.mpr fun x ↦ open_of_gdelta h (hg x)

/-- A T₁ almost P-space has an almost P duplicate. -/
theorem almostP_of_t1 [T1Space X] (h : AlmostPSpace X) :
    AlmostPSpace (AlexandroffDuplicate X) := by
  refine almostP_iff_t1.mpr fun x hx ↦ ?_
  obtain ⟨y, hy⟩ := h _ hx (singleton_nonempty _)
  obtain rfl : y = x := interior_subset hy
  exact subset_interior_iff_isOpen.mp (singleton_subset_iff.mpr hy)

end TopologyByExample.AlexandroffDuplicate
