/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Basic

/-!
# Attaching a space by giving each point a local generic point

For a function from the new space to the old space, take the disjoint
union with open traces on both pieces and require every neighbourhood of
a new point to contain its image. The old piece is open and dense, the
new piece closed. Collapsing the new points onto their sites is continuous
when the specified map is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

/-- The space obtained by attaching each point of `W` at the indicated point of `B`. -/
inductive LocalAttachment {B W : Type*} (f : W → B)
  /-- A point of the old space. -/
  | old : B → LocalAttachment f
  /-- A point attached at its image. -/
  | added : W → LocalAttachment f

namespace LocalAttachment

variable {B W : Type*} {f : W → B}

/-- Send each additional point to its site. -/
def proj : LocalAttachment f → B
  | old b => b
  | added w => f w

variable [TopologicalSpace B] [TopologicalSpace W]

/-- The two traces of an open set are open and the old trace must contain
the sites of the new trace. -/
structure Opens (U : Set (LocalAttachment f)) : Prop where
  /-- The old trace. -/
  left : IsOpen (old ⁻¹' U)
  /-- The attached trace. -/
  right : IsOpen (added ⁻¹' U)
  /-- Every neighbourhood of a new point contains its site. -/
  site : ∀ w, added w ∈ U → old (f w) ∈ U

instance : TopologicalSpace (LocalAttachment f) where
  IsOpen := Opens
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ h k := ⟨h.left.inter k.left, h.right.inter k.right,
    fun w hw ↦ ⟨h.site w hw.1, k.site w hw.2⟩⟩
  isOpen_sUnion F h := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).left
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).right
    · rintro w ⟨U, hu, hw⟩
      exact ⟨U, hu, (h U hu).site _ hw⟩

theorem open_iff {U : Set (LocalAttachment f)} : IsOpen U ↔ Opens U := Iff.rfl

theorem embedding_old : IsOpenEmbedding (old : B → LocalAttachment f) := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_def.mpr fun _ hu ↦ (open_iff.mp hu).left, fun _ _ h ↦ old.inj h,
      fun U hu ↦ open_iff.mpr ⟨?_, ?_, ?_⟩⟩
  · rwa [preimage_image_eq _ (fun _ _ h ↦ old.inj h)]
  · convert (isOpen_empty : IsOpen (∅ : Set W)) using 1
    ext
    simp
  · rintro _ ⟨_, _, h⟩
    cases h

theorem embedding_added : IsClosedEmbedding (added : W → LocalAttachment f) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨continuous_def.mpr fun _ hu ↦ (open_iff.mp hu).right, fun _ _ h ↦ added.inj h,
      fun U hu ↦ isOpen_compl_iff.mp (open_iff.mpr ⟨?_, ?_, ?_⟩)⟩
  · convert (isOpen_univ : IsOpen (univ : Set B)) using 1
    ext
    simp
  · rwa [preimage_compl, preimage_image_eq _ (fun _ _ h ↦ added.inj h), isOpen_compl_iff]
  · rintro _ _ ⟨_, _, h⟩
    cases h

theorem continuous_proj (h : Continuous f) : Continuous (proj : LocalAttachment f → B) :=
  continuous_def.mpr fun _ hu ↦ open_iff.mpr ⟨hu, hu.preimage h, fun _ hw ↦ hw⟩

theorem specializes (x : LocalAttachment f) : old (proj x) ⤳ x := by
  cases x with
  | old _ => exact specializes_rfl
  | added w => exact specializes_iff_forall_open.mpr fun _ hu ↦ (open_iff.mp hu).site w

theorem dense_old : DenseRange (old : B → LocalAttachment f) :=
  fun y ↦ (specializes y).mem_closed isClosed_closure (subset_closure (mem_range_self _))

instance [T0Space B] [T0Space W] : T0Space (LocalAttachment f) := by
  refine (t0Space_iff_inseparable _).mpr fun x y h ↦ ?_
  have e := embedding_old (f := f)
  have i := embedding_added (f := f)
  cases x <;> cases y
  · exact congrArg old (e.isInducing.inseparable_iff.mp h).eq
  · obtain ⟨_, he⟩ := h.symm.specializes.mem_open e.isOpen_range (mem_range_self _)
    cases he
  · obtain ⟨_, he⟩ := h.specializes.mem_open e.isOpen_range (mem_range_self _)
    cases he
  · exact congrArg added (i.isInducing.inseparable_iff.mp h).eq

end LocalAttachment

end TopologyByExample
