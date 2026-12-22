/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianUnit
import TopologyByExample.Slices.FiniteT0.BundlePart01
import TopologyByExample.Spaces.LeafBundle011
import TopologyByExample.Theorems.ArtinianCoversBase
import TopologyByExample.Theorems.ArtinianFiniteUnit
import TopologyByExample.Theorems.LeafBundle001
import Mathlib.Tactic.TypeStar

/-!
# Dimension and homotopy units on finite retracts

Ultraconnected inverse images of principal opens let finite covers descend.
A compact retract of a connected Artinian H-space is contractible, so a
finite retract meeting the component of the unit has an H-space structure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A finite open cover descends along a surjection with nonempty ultraconnected
inverse images of principal opens, up to shrinking. -/
theorem descend_cover [AlexandrovDiscrete Y] (r : C(X, Y)) (hs : Function.Surjective r)
    (hu : ∀ y, UltraconnectedSpace (r ⁻¹' nhdsKer {y})) {m : ℕ} (U : Fin m → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ V : Fin m → Set Y, (∀ i, IsOpen (V i)) ∧ (∀ i, r ⁻¹' V i ⊆ U i) ∧
      (⋃ i, V i) = univ := by
  have hall (y : Y) : ∃ i, r ⁻¹' nhdsKer {y} ⊆ U i := by
    obtain ⟨x, hx⟩ := hs y
    have := hu y
    have hn : (r ⁻¹' nhdsKer {y}).Nonempty :=
      ⟨x, subset_nhdsKer (mem_singleton_iff.mpr hx)⟩
    exact subset_of_finite_cover hn ho fun z _ ↦ mem_iUnion.mp (hc.ge (mem_univ z))
  let V (i : Fin m) := {y : Y | r ⁻¹' nhdsKer {y} ⊆ U i}
  refine ⟨V, fun i ↦ isOpen_iff_forall_specializes.mpr fun x y hxy hy ↦ ?_,
    fun i x hx ↦ hx (subset_nhdsKer (mem_singleton _)), ?_⟩
  · exact (preimage_mono (specializes_iff_nhdsKer_subset.mp hxy)).trans hy
  exact eq_univ_of_forall fun y ↦ mem_iUnion.mpr (hall y)

/-- Every covering dimension bound is equivalent on an Alexandrov retract
and on its ambient space when principal opens have ultraconnected preimages. -/
theorem dimension_iff [AlexandrovDiscrete Y] (r : C(X, Y)) (i : C(Y, X))
    (hr : ∀ y, r (i y) = y) (hu : ∀ y, UltraconnectedSpace (r ⁻¹' nhdsKer {y})) (n : ℕ) :
    CoveringDimLe X n ↔ CoveringDimLe Y n := by
  refine ⟨fun h ↦ CoveringDimLe.of_retract h i r hr, fun h m U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hsub, hv'⟩ := descend_cover r (fun y ↦ ⟨i y, hr y⟩) hu U ho hc
  obtain ⟨W, hw, hwv, hcov, hmult⟩ := h m V hv hv'
  refine ⟨fun j ↦ r ⁻¹' W j, fun j ↦ (hw j).preimage r.continuous,
    fun j ↦ (preimage_mono (hwv j)).trans (hsub j), ?_, fun x ↦ hmult (r x)⟩
  rw [← preimage_iUnion, hcov, preimage_univ]

/-- Every compact retract of a path connected Artinian H-space is contractible. -/
theorem contractible_compact_retract [ArtinianSpace X] [PathConnectedSpace X]
    [AdmitsHSpaceStructure X] [CompactSpace Y] (r : C(X, Y)) (i : C(Y, X))
    (hr : ∀ y, r (i y) = y) : ContractibleSpace Y := by
  have := alexandrov (X := X)
  obtain ⟨m, U, ho, hc, hn, hu, -⟩ := irredundant_cover (X := X)
  obtain ⟨j, g, hg⟩ := UnitCover.dominated U ho hc hn hu
  have := hu j
  have := (hn j).to_subtype
  let b := ContinuousMap.subtypeVal (U j)
  obtain ⟨y, hy⟩ := (LocalHomotopy.nullhomotopic_ultraconnected (g.comp i)).comp_right (r.comp b)
  have hri : r.comp i = ContinuousMap.id Y := ContinuousMap.ext hr
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨y, ?_⟩
  rw [← hri]
  exact ((ContinuousMap.Homotopic.refl r).comp (hg.symm.comp (.refl i))).trans hy

/-- A finite retract meeting the path component of a homotopy unit of an Artinian
space has a homotopy unit. -/
theorem unit_retract [ArtinianSpace X] [h : AdmitsHSpaceStructure X] [Finite Y]
    (r : C(X, Y)) (i : C(Y, X)) (hr : ∀ y, r (i y) = y)
    (hj : ∀ x, Joined x (i (r x))) : AdmitsHSpaceStructure Y := by
  have := alexandrov (X := X)
  obtain ⟨x, hx⟩ := FiniteT0.admitsHSpaceStructure_iff_pathComponent.mp h
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  have : ArtinianSpace (pathComponent x) := of_isInducing Topology.IsInducing.subtypeVal
  let R : C(pathComponent x, pathComponent (r x)) :=
    ⟨fun z ↦ ⟨r z.val, Joined.map z.property r.continuous⟩,
      (r.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  let I : C(pathComponent (r x), pathComponent x) :=
    ⟨fun z ↦ ⟨i z.val, (hj x).trans (Joined.map z.property i.continuous)⟩,
      (i.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  have := contractible_compact_retract R I (fun z ↦ Subtype.ext (hr z.val))
  exact FiniteT0.admitsHSpaceStructure_iff_pathComponent.mpr
    ⟨r x, FiniteOpens.admitsHSpace inferInstance⟩

end TopologyByExample.ArtinianSpace
