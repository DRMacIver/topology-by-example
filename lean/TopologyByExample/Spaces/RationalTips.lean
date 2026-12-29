/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import Mathlib.Topology.Algebra.Order.Archimedean

/-!
# Real lines with isolated tips at rational coordinates

Each real number supports a family of indistinguishable ground points.
An isolated tip is added over each rational. Every open set containing a
ground point contains its entire fibre. This allows both refinements and
compact coverings to be lifted from a ground copy of the real line.

With one ground point in each fibre the space is T₁⁄₂. With two ground
points in each fibre every nonempty subset has an accumulation point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RationalTips

/-- A ground point for each label at every real number, plus one tip at each rational. -/
inductive Point (B : Type)
  | ground (b : B) (x : ℝ)
  | tip (q : ℚ)

open Point

variable {B : Type}

instance : Nontrivial (Point B) := ⟨tip 0, tip 1, by simp⟩

/-- The real coordinate of a point. -/
def project : Point B → ℝ
  | ground _ x => x
  | tip q => q

instance : TopologicalSpace (Point B) where
  IsOpen U := ∀ b : B, IsOpen (ground b ⁻¹' U) ∧ ∀ y, ground b (project y) ∈ U → y ∈ U
  isOpen_univ := fun _ ↦ ⟨isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv b :=
    ⟨(hu b).1.inter (hv b).1, fun y hy ↦ ⟨(hu b).2 y hy.1, (hv b).2 y hy.2⟩⟩
  isOpen_sUnion S hs b := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu b).1
    rintro y ⟨U, hu, hy⟩
    exact ⟨U, hu, (hs U hu b).2 y hy⟩

/-- Each ground section is continuous. -/
theorem continuous_ground (b : B) : Continuous (ground b) :=
  continuous_def.mpr fun _ hu ↦ (hu b).1

/-- The projection to the real coordinate is continuous. -/
theorem continuous_project : Continuous (project (B := B)) :=
  continuous_def.mpr fun _ hv _ ↦ ⟨hv, fun _ h ↦ h⟩

/-- Every point specialises to each ground point in its fibre. -/
theorem specializes_ground (b : B) (y : Point B) : y ⤳ ground b (project y) :=
  specializes_iff_forall_open.mpr fun _ hu hy ↦ (hu b).2 y hy

/-- Maps into T₁ spaces factor continuously through the projection. -/
theorem factors_through_project {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {f : Point B → Y} (hf : Continuous f) (b : B) :
    ∃ g : ℝ → Y, Continuous g ∧ f = g ∘ project :=
  ⟨f ∘ ground b, hf.comp (continuous_ground b),
    funext fun y ↦ ((specializes_ground b y).map hf).eq⟩

/-- A set of tips is open. -/
theorem isOpen_tips (T : Set ℚ) : IsOpen (tip (B := B) '' T) := by
  intro b
  refine ⟨?_, ?_⟩
  · simp [preimage]
  rintro y ⟨q, -, h⟩
  cases h

/-- The open sets are the inverse images of real open sets enlarged by arbitrary tips. -/
theorem isOpen_iff [Nonempty B] {U : Set (Point B)} :
    IsOpen U ↔ ∃ V : Set ℝ, IsOpen V ∧ ∃ T : Set ℚ, U = project ⁻¹' V ∪ tip '' T := by
  obtain ⟨b⟩ := ‹Nonempty B›
  constructor
  · intro hu
    refine ⟨_, (hu b).1, tip ⁻¹' U, Subset.antisymm ?_ ?_⟩
    · rintro (⟨c, x⟩ | q) hy
      · exact Or.inl ((hu c).2 (ground b x) hy)
      · exact Or.inr ⟨q, hy, rfl⟩
    exact union_subset (fun y hy ↦ (hu b).2 y hy) (image_preimage_subset _ _)
  rintro ⟨V, hv, T, rfl⟩
  exact (hv.preimage continuous_project).union (isOpen_tips T)

/-- Each tip is isolated. -/
theorem isOpen_tip (q : ℚ) : IsOpen ({tip q} : Set (Point B)) := by
  simpa only [image_singleton] using isOpen_tips (B := B) {q}

/-- Rational density supplies a tip in every open neighbourhood of a ground point. -/
theorem denseIsolatedPoints : DenseIsolatedPoints (Point B) := by
  apply DenseIsolatedPoints.iff.mpr
  rintro U hu ⟨(⟨b, x⟩ | q), hy⟩
  · obtain ⟨q, hq⟩ := Rat.denseRange_cast.exists_mem_open (hu b).1 ⟨x, hy⟩
    exact ⟨tip q, (hu b).2 (tip q) hq, isOpen_tip q⟩
  exact ⟨tip q, hy, isOpen_tip q⟩

/-- Lift a countable basis of the line and add the isolated singletons. -/
theorem secondCountable : SecondCountableTopology (Point B) := by
  obtain ⟨D, hd, -, hb⟩ := exists_countable_basis ℝ
  let E := (preimage (project (B := B)) '' D) ∪ range fun q : ℚ ↦ {tip q}
  refine IsTopologicalBasis.secondCountableTopology (b := E) ?_
    ((hd.image _).union (countable_range _))
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun y U hy hu ↦ ?_
  · rintro _ (⟨V, hv, rfl⟩ | ⟨q, rfl⟩)
    · exact (hb.isOpen hv).preimage continuous_project
    exact isOpen_tip q
  cases y with
  | ground b x =>
    obtain ⟨V, hv, hx, hsub⟩ := hb.mem_nhds_iff.mp ((hu b).1.mem_nhds (x := x) hy)
    exact ⟨_, Or.inl ⟨V, hv, rfl⟩, hx, fun y h ↦ (hu b).2 y (hsub h)⟩
  | tip q => exact ⟨_, Or.inr (mem_range_self q), rfl, singleton_subset_iff.mpr hy⟩

variable [Nonempty B]

/-- Clopen sets are determined by their traces on a connected ground section. -/
theorem preconnected : PreconnectedSpace (Point B) := by
  obtain ⟨b⟩ := ‹Nonempty B›
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  have he : project ⁻¹' (ground b ⁻¹' U) = U := by
    ext y
    refine ⟨(hu.isOpen b).2 y, fun hy ↦ ?_⟩
    by_contra hn
    exact (hu.isClosed.isOpen_compl b).2 y hn hy
  rw [← he]
  rcases isClopen_iff.mp (hu.preimage (continuous_ground b)) with h | h <;> simp [h]

/-- The real coordinate gives an unbounded continuous function. -/
theorem not_pseudocompact : ¬ PseudocompactSpace (Point B) := by
  obtain ⟨b⟩ := ‹Nonempty B›
  intro h
  obtain ⟨M, hm⟩ := (h.bddAbove_and_bddBelow_range ⟨project, continuous_project⟩).1
  obtain ⟨x, hx⟩ := exists_gt M
  exact hx.not_ge (hm ⟨ground b x, rfl⟩)

/-- Lift a locally finite refinement on a ground section by the projection. -/
theorem paracompact : ParacompactSpace (Point B) := by
  obtain ⟨b⟩ := ‹Nonempty B›
  constructor
  intro ι U ho hc
  obtain ⟨V, hv, he, hl, hs⟩ := precise_refinement (fun i ↦ ground b ⁻¹' U i)
    (fun i ↦ (ho i b).1) (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨ι, fun i ↦ project ⁻¹' V i, fun i ↦ (hv i).preimage continuous_project,
    ?_, hl.preimage_continuous continuous_project, fun i ↦ ⟨i, ?_⟩⟩
  · rw [← preimage_iUnion, he, preimage_univ]
  exact fun y hy ↦ (ho i b).2 y (hs i hy)

/-- Inverse images of compact sets are compact, by taking finite subcovers on
a ground section. -/
theorem isCompact_preimage {K : Set ℝ} (hk : IsCompact K) :
    IsCompact (project (B := B) ⁻¹' K) := by
  obtain ⟨b⟩ := ‹Nonempty B›
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover (fun i ↦ ground b ⁻¹' U i)
    (fun i ↦ (ho i b).1) (by rw [← preimage_iUnion]; exact fun x hx ↦ hc (a := ground b x) hx)
  refine ⟨s, fun y hy ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hs hy)
  exact mem_iUnion₂.mpr ⟨i, hi, (ho i b).2 y h⟩

/-- Lift a compact covering of the line. -/
theorem sigmaCompact : SigmaCompactSpace (Point B) := by
  obtain ⟨K, hk, hc⟩ := SigmaCompactSpace.exists_compact_covering (X := ℝ)
  exact SigmaCompactSpace_iff_exists_compact_covering.mpr
    ⟨fun n ↦ project ⁻¹' K n, fun n ↦ isCompact_preimage (hk n),
      by rw [← preimage_iUnion, hc, preimage_univ]⟩

/-- Compact neighbourhoods lift along the same projection as the compact covering. -/
theorem sigmaLocallyCompact :
    SigmaCompactSpace (Point B) ∧ WeaklyLocallyCompactSpace (Point B) := by
  refine ⟨sigmaCompact, ⟨fun y ↦ ?_⟩⟩
  obtain ⟨K, hk, hy⟩ := exists_compact_mem_nhds (project y)
  exact ⟨_, isCompact_preimage hk, continuous_project.continuousAt.preimage_mem_nhds hy⟩

/-- With one ground label, the ground singletons are closed and the tips isolated. -/
theorem tHalf : THalfSpace (Point Unit) := by
  rintro (⟨⟨⟩, x⟩ | q)
  · right
    rw [← isOpen_compl_iff]
    rintro ⟨⟩
    refine ⟨?_, ?_⟩
    · rw [preimage_compl, show ground () ⁻¹' {ground () x} = {x} by ext; simp]
      exact isClosed_singleton.isOpen_compl
    rintro y h rfl
    exact h rfl
  exact Or.inl (isOpen_tip q)

/-- With two ground labels each point specialises to a different ground point,
so no singleton is closed. -/
theorem noClosedPoint : ¬ HasClosedPoint (Point Bool) := by
  rintro ⟨x, hx⟩
  obtain ⟨b, hb⟩ : ∃ b : Bool, x ≠ ground b (project x) := by
    cases x with
    | ground c y => exact ⟨!c, by cases c <;> simp⟩
    | tip q => exact ⟨false, by simp⟩
  exact hb.symm ((specializes_ground b x).mem_closed hx rfl)

end TopologyByExample.RationalTips
