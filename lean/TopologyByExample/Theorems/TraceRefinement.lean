/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
import Mathlib.Tactic.TypeStar

/-!
# Refinement along a dense subspace

Given a dense subset D of K, refine the topology at each point x by
retaining x and the traces on D of its original neighbourhoods.
The refinement is H-closed whenever K is compact Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The underlying set for the trace refinement of a space along a subset. -/
structure TraceRefinement (D : Set X) where
  /-- The point in the original space. -/
  val : X

namespace TraceRefinement

variable {D : Set X}

instance : TopologicalSpace (TraceRefinement D) where
  IsOpen W := ∀ x ∈ W, ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ val ⁻¹' (U ∩ D) ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter _ _ hv hw x hx := by
    obtain ⟨U, hu, hux, hs⟩ := hv x hx.1
    obtain ⟨V, hv, hvx, ht⟩ := hw x hx.2
    exact ⟨U ∩ V, hu.inter hv, ⟨hux, hvx⟩, fun _ hy ↦
      ⟨hs ⟨hy.1.1, hy.2⟩, ht ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, hu, hs⟩ := h W hw x hm
    exact ⟨U, ho, hu, hs.trans (subset_sUnion_of_mem hw)⟩

/-- Every original open set stays open. -/
theorem continuous_val : Continuous (val : TraceRefinement D → X) :=
  continuous_def.mpr fun U ho _ hx ↦ ⟨U, ho, hx, preimage_mono inter_subset_left⟩

omit [TopologicalSpace X] in
/-- The identity on points is injective. -/
theorem val_injective : Function.Injective (val : TraceRefinement D → X) :=
  fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h

instance [T2Space X] : T2Space (TraceRefinement D) :=
  T2Space.of_injective_continuous val_injective continuous_val

instance [Nontrivial X] : Nontrivial (TraceRefinement D) :=
  Function.Surjective.nontrivial (f := val) (fun x ↦ ⟨mk x, rfl⟩)

/-- The original subspace included in the refinement. -/
def core (x : D) : TraceRefinement D := mk x.val

/-- Continuity of the inclusion of the original subspace. -/
theorem continuous_core : Continuous (core : D → TraceRefinement D) := by
  refine continuous_def.mpr fun W ho ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hxU, hs⟩ := ho (core x) hx
  exact ⟨Subtype.val ⁻¹' U, fun y hy ↦ hs ⟨hy, y.property⟩, hu.preimage continuous_subtypeVal, hxU⟩

/-- The trace has its original topology and is open. -/
theorem openEmbedding_core : IsOpenEmbedding (core : D → TraceRefinement D) := by
  refine .of_continuous_injective_isOpenMap continuous_core ?_ ?_
  · exact fun _ _ h ↦ Subtype.ext (congrArg val h)
  intro V hv x hx
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨x, hx, rfl⟩ := hx
  exact ⟨U, hu, hx, fun y hy ↦ ⟨⟨y.val, hy.2⟩, hy.1, rfl⟩⟩

/-- Open traces with a single point adjoined. -/
theorem isOpen_basic (x : TraceRefinement D) {U : Set X} (ho : IsOpen U) (hx : x.val ∈ U) :
    IsOpen (insert x (val ⁻¹' (U ∩ D))) := by
  intro y hy
  refine ⟨U, ho, ?_, subset_insert _ _⟩
  rcases hy with rfl | h
  · exact hx
  · exact h.1

/-- Every subset of the remainder is closed. -/
theorem isClosed_of_subset_remainder {A : Set (TraceRefinement D)}
    (h : ∀ x ∈ A, x.val ∉ D) : IsClosed A :=
  ⟨fun _ _ ↦ ⟨univ, isOpen_univ, trivial, fun y hy ha ↦ h y ha hy.2⟩⟩

/-- The remainder is discrete. -/
theorem isDiscrete_remainder : IsDiscrete ((val ⁻¹' D)ᶜ : Set (TraceRefinement D)) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  refine ⟨insert x (val ⁻¹' (univ ∩ D)), isOpen_basic x isOpen_univ trivial, ?_⟩
  ext y
  constructor
  · rintro ⟨hy, h⟩
    rcases hy with rfl | hy
    · rfl
    · exact (h hy.2).elim
  rintro rfl
  exact ⟨mem_insert _ _, hx⟩

/-- A trace on a dense subset is dense in the corresponding open set. -/
theorem mem_closure_trace (hd : Dense D) {V : Set X} {W : Set (TraceRefinement D)}
    (hv : IsOpen V) (hs : val ⁻¹' (V ∩ D) ⊆ W) {x : TraceRefinement D} (hx : x.val ∈ V) :
    x ∈ closure W := by
  refine mem_closure_iff.mpr fun O ho hxO ↦ ?_
  obtain ⟨U, hu, hU, hsub⟩ := ho x hxO
  obtain ⟨y, ⟨hy, hy'⟩, h⟩ := hd.inter_open_nonempty _ (hu.inter hv) ⟨x.val, hU, hx⟩
  exact ⟨mk y, hsub ⟨hy, h⟩, hs ⟨hy', h⟩⟩

/-- The original dense subset remains dense in the refinement. -/
theorem denseRange_core (hd : Dense D) : DenseRange (core : D → TraceRefinement D) :=
  fun x ↦ mem_closure_trace hd (W := range core) isOpen_univ
    (fun _ hy ↦ ⟨⟨_, hy.2⟩, rfl⟩) (mem_univ x.val)

/-- Refining a compact Hausdorff space along a dense subspace gives an H-closed space. -/
theorem hClosed [CompactSpace X] [T2Space X] (hd : Dense D) : HClosedSpace (TraceRefinement D) := by
  refine ⟨inferInstance, fun 𝒰 ho hc ↦ ?_⟩
  choose W hw hx using fun x : X ↦
    mem_sUnion.mp (hc.symm ▸ mem_univ (mk x) : mk x ∈ ⋃₀ 𝒰)
  choose V hv hm hs using fun x ↦ ho (W x) (hw x) _ (hx x)
  obtain ⟨s, ht⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨W '' (s : Set X), image_subset_iff.mpr (fun x _ ↦ hw x), s.finite_toSet.image _,
    fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (ht (mem_univ x.val))
  exact ⟨W y, mem_image_of_mem _ hy, mem_closure_trace hd (hv y) (hs y) hxy⟩

end TraceRefinement

end TopologyByExample
