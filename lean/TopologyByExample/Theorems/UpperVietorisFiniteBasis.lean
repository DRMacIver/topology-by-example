/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.GDelta.Basic

/-!
# The nonempty finite upper Vietoris hyperspace

The boxes are path connected via pairwise unions. For a regular base space,
a box can be refined using an open neighbourhood of a finite set whose
closure lies in the prescribed open set. The singleton points then control
the interior of the closure of the smaller box.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The nonempty finite subsets with the upper Vietoris topology. -/
@[ext] structure FiniteUpper (X : Type*) where
  /-- Underlying finite set. -/
  val : Finset X
  /-- Each member contains a point. -/
  nonempty : val.Nonempty

namespace FiniteUpper

variable {X : Type*}

/-- The box of a set consists of the nonempty finite sets contained in it. -/
def box (U : Set X) : Set (FiniteUpper X) := {A | (A.val : Set X) ⊆ U}

/-- The singleton corresponding to an original point. -/
def one (x : X) : FiniteUpper X := ⟨{x}, by simp⟩

@[simp] theorem one_mem {U : Set X} {x : X} : one x ∈ box U ↔ x ∈ U := by
  simp [box, one]

instance [Countable X] : Countable (FiniteUpper X) :=
  Function.Injective.countable (f := val) fun _ _ ↦ FiniteUpper.ext

instance [Nonempty X] : Nonempty (FiniteUpper X) := Nonempty.map one ‹Nonempty X›

instance [Nontrivial X] : Nontrivial (FiniteUpper X) := by
  obtain ⟨x, y, h⟩ := exists_pair_ne X
  exact ⟨one x, one y, fun he ↦ h (by simpa [one] using congrArg val he)⟩

instance [Infinite X] : Infinite (FiniteUpper X) :=
  Infinite.of_injective one fun _ _ he ↦ by simpa [one] using congrArg val he

variable [TopologicalSpace X]

instance : TopologicalSpace (FiniteUpper X) where
  IsOpen G := ∀ A ∈ G, ∃ U : Set X, IsOpen U ∧ A ∈ box U ∧ box U ⊆ G
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  isOpen_inter _ _ h k A ha := by
    obtain ⟨U, hu, hx, hs⟩ := h A ha.1
    obtain ⟨V, hv, hy, ht⟩ := k A ha.2
    refine ⟨U ∩ V, hu.inter hv, subset_inter hx hy, fun B hb ↦ ?_⟩
    exact ⟨hs (fun _ hm ↦ (hb hm).1), ht (fun _ hm ↦ (hb hm).2)⟩
  isOpen_sUnion _ h := by
    rintro A ⟨G, hg, ha⟩
    obtain ⟨U, hu, hx, hs⟩ := h G hg A ha
    exact ⟨U, hu, hx, hs.trans (subset_sUnion_of_mem hg)⟩

/-- Boxes of open sets are open. -/
theorem open_box {U : Set X} (h : IsOpen U) : IsOpen (box U) :=
  fun _ ha ↦ ⟨U, h, ha, Subset.rfl⟩

/-- A finite set specialises to every larger finite set. -/
theorem spec {A B : FiniteUpper X} (h : A.val ⊆ B.val) : A ⤳ B := by
  refine specializes_iff_forall_open.mpr fun G ho hb ↦ ?_
  obtain ⟨U, _, hu, hs⟩ := ho B hb
  exact hs ((Finset.coe_subset.mpr h).trans hu)

instance [T1Space X] : T0Space (FiniteUpper X) where
  t0 A B h := by
    apply FiniteUpper.ext
    ext x
    have e := h.mem_open_iff (open_box (isOpen_compl_singleton (x := x)))
    apply not_iff_not.mp
    simpa [box, subset_compl_singleton_iff] using e

instance : UltraconnectedSpace (FiniteUpper X) := by
  classical
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun A B ↦ ?_
  exact ⟨⟨A.val ∪ B.val, A.nonempty.mono Finset.subset_union_left⟩,
    spec Finset.subset_union_left, spec Finset.subset_union_right⟩

private theorem path_box {U : Set X} {A : FiniteUpper X} (ha : A ∈ box U) :
    IsPathConnected (box U) := by
  classical
  refine ⟨A, ha, fun B hb ↦ ?_⟩
  let C : FiniteUpper X := ⟨A.val ∪ B.val, A.nonempty.mono Finset.subset_union_left⟩
  have hc : C ∈ box U := by
    intro x hx
    exact (Finset.mem_union.mp hx).elim (fun h ↦ ha h) (fun h ↦ hb h)
  have h₁ : A ⤳ C := spec Finset.subset_union_left
  have h₂ : B ⤳ C := spec Finset.subset_union_right
  exact (h₁.joinedIn ha hc).trans (h₂.joinedIn hb hc).symm

instance : LocallyPathConnectedSpace (FiniteUpper X) where
  path_connected_basis A := by
    refine ⟨fun G ↦ ⟨fun h ↦ ?_, fun ⟨_, hv, hs⟩ ↦ mem_of_superset hv.1 hs⟩⟩
    obtain ⟨V, hv, ho, ha⟩ := mem_nhds_iff.mp h
    obtain ⟨U, hu, hx, hs⟩ := ho A ha
    exact ⟨_, ⟨(open_box hu).mem_nhds hx, path_box hx⟩, hs.trans hv⟩

instance [SecondCountableTopology X] : SecondCountableTopology (FiniteUpper X) := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis X
  have : Countable B := hc
  let W := fun F : Finset B ↦ box (⋃ V ∈ F, V.val)
  refine IsTopologicalBasis.secondCountableTopology (b := range W)
    (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_) (countable_range W)
  · rintro _ ⟨F, rfl⟩
    exact open_box (isOpen_biUnion fun V _ ↦ hb.isOpen V.property)
  intro A G ha hg
  obtain ⟨U, hu, hx, hs⟩ := hg A ha
  have aux (x : ↥A.val) : ∃ V : B, x.val ∈ V.val ∧ V.val ⊆ U := by
    obtain ⟨V, hv, hm, ht⟩ := hb.exists_subset_of_mem_open (hx x.property) hu
    exact ⟨⟨V, hv⟩, hm, ht⟩
  choose V hm ht using aux
  let F := (finite_range V).toFinset
  refine ⟨_, mem_range_self F, ?_, fun C hC ↦ hs ?_⟩
  · intro x h
    exact mem_iUnion₂.mpr ⟨V ⟨x, h⟩, (Finite.mem_toFinset _).mpr (mem_range_self _), hm _⟩
  intro x h
  obtain ⟨v, hv, hy⟩ := mem_iUnion₂.mp (hC h)
  obtain ⟨y, rfl⟩ := (Finite.mem_toFinset _).mp hv
  exact ht y hy

private theorem regular_refine (U : Set X) :
    interior (closure (box U)) ⊆ box (closure U) := by
  intro A ha x hx
  obtain ⟨V, _, hv, hs⟩ := (show IsOpen (interior (closure (box U))) from isOpen_interior) A ha
  have hm : one x ∈ closure (box U) := interior_subset (hs (one_mem.mpr (hv hx)))
  refine mem_closure_iff.mpr fun W hw hxw ↦ ?_
  obtain ⟨B, hb, hb'⟩ := mem_closure_iff.mp hm _ (open_box hw) (one_mem.mpr hxw)
  obtain ⟨y, hy⟩ := B.nonempty
  exact ⟨y, hb hy, hb' hy⟩

instance [RegularSpace X] : SemiregularSpace (FiniteUpper X) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  intro A G ha hg
  obtain ⟨U, hu, hx, hs⟩ := hg A ha
  obtain ⟨V, hv, hm, ht⟩ := A.val.finite_toSet.isCompact.exists_isOpen_closure_subset
    (hu.mem_nhdsSet.mpr hx)
  exact ⟨_, isRegularOpen_interior_closure (box V), interior_maximal subset_closure
    (open_box hv) hm, fun B hb ↦ hs (fun _ h ↦ ht (regular_refine V hb h))⟩

end FiniteUpper
end TopologyByExample
