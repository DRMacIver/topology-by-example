/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separating countable traces in the complete arc space

It is enough to separate two points by open sets disjoint on any prescribed
countable set. This is equivalent to every separable subspace being Hausdorff.
In particular paths have Hausdorff images and loop erasure works there.

The complete arc construction preserves this property. Near a vertex, project
each edge point to its nearer endpoint. A lifted neighbourhood of radius 1/2
projects into the original neighbourhood. We may therefore use the countable
image under this projection as a test set in the base.

The edge separation argument adapts David R. MacIver's CompleteArcSpace module.
Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableArcSeparation

open CompleteArcSpace

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Distinct points have neighbourhoods disjoint on a prescribed countable set. -/
@[expose] public def Separates (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (D : Set X), D.Countable → ∀ x y : X, x ≠ y →
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ ∀ z ∈ D, z ∈ U → z ∉ V

/-- Two limits of a sequence would fail separation on its range. -/
public theorem unique (hs : Separates X) : UniqueSequentialLimitsSpace X where
  eq_of_tendsto {u x y} hx hy := by
    by_contra hn
    obtain ⟨U, V, hu, hv, hxu, hyv, h⟩ := hs _ (countable_range u) x y hn
    obtain ⟨n, hn, hm⟩ := ((hx.eventually (hu.mem_nhds hxu)).and
      (hy.eventually (hv.mem_nhds hyv))).exists
    exact h _ (mem_range_self n) hn hm

/-- Every separable subspace is Hausdorff. -/
public theorem t2 (hs : Separates X) [SeparableSpace Y]
    {f : Y → X} (hc : Continuous f) (hi : Function.Injective f) : T2Space Y := by
  obtain ⟨D, hd, hd'⟩ := exists_countable_dense Y
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hx, hy, h⟩ := hs _ (hd.image f) (f x) (f y) (hi.ne hxy)
  refine ⟨_, _, hu.preimage hc, hv.preimage hc, hx, hy, disjoint_left.mpr ?_⟩
  intro z hz hm
  obtain ⟨w, hw, hw₁, hw₂⟩ := hd'.exists_mem_open ((hu.preimage hc).inter
    (hv.preimage hc)) ⟨z, hz, hm⟩
  exact h _ (mem_image_of_mem _ hw) hw₁ hw₂

/-- Every path-connected subspace is arc connected. -/
public theorem arcs (hs : Separates X) [PathPreconnectedSpace Y]
    {f : Y → X} (hc : Continuous f) (hi : Function.Injective f) : ArcConnectedSpace Y := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  have : SeparableSpace (range p) :=
    (rangeFactorization_surjective (f := p)).denseRange.separableSpace
      (p.continuous.subtype_mk fun t ↦ mem_range_self t)
  have : T2Space (range p) := t2 hs (hc.comp continuous_subtypeVal)
    (hi.comp Subtype.val_injective)
  let r : Path (⟨x, 0, p.source⟩ : range p) ⟨y, 1, p.target⟩ :=
    { toFun := fun t ↦ ⟨p t, mem_range_self t⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  obtain ⟨q, hq, _⟩ := PathLoopErasure.path_contains_injective r
    (fun e ↦ hxy (congrArg Subtype.val e))
  exact ⟨q.map continuous_subtypeVal, IsEmbedding.subtypeVal.comp
    (q.continuous.isClosedEmbedding hq).isEmbedding⟩

/-- In this setting locally path connected implies locally arc connected. -/
public theorem local_arcs (hs : Separates X) [LocallyPathConnectedSpace X] :
    LocallyArcConnectedSpace X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  let V := pathComponentIn U x
  have : PathConnectedSpace V :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponentIn hx)
  exact ⟨V, hu.pathComponentIn x, mem_pathComponentIn_self hx, pathComponentIn_subset,
    arcs hs continuous_subtypeVal Subtype.val_injective⟩

private noncomputable def near : CompleteArcSpace X → X
  | .inl x => x
  | .inr (e, t) => if t.val < 1 / 2 then e.val.1 else e.val.2

omit [TopologicalSpace X] in
private theorem near_mem {U : Set X} {x : CompleteArcSpace X}
    (h : x ∈ openLiftWith U (1 / 2)) : near x ∈ U := by
  rcases x with x | ⟨e, t⟩
  · exact h
  change (if t.val < 1 / 2 then e.val.1 else e.val.2) ∈ U
  rcases h with ⟨_, _, hu, hv⟩ | ⟨hu, ht⟩ | ⟨hv, ht⟩
  · split
    · exact hu
    · exact hv
  · rw [ite_eq_left ht]
    exact hu
  · have hn : ¬ t.val < 1 / 2 := by linarith
    rw [ite_eq_right hn]
    exact hv

private theorem vertex_edge [T1Space X] (x : X) (e : Edge X) (t : OpenI) :
    ∃ U V : Set (CompleteArcSpace X), IsOpen U ∧ IsOpen V ∧
      vertex x ∈ U ∧ edgePt e t ∈ V ∧ Disjoint U V := by
  obtain ⟨U, hU, hxU, hnotBoth⟩ : ∃ U, IsOpen U ∧ x ∈ U ∧ ¬(e.val.1 ∈ U ∧ e.val.2 ∈ U) := by
    by_cases h : x = e.val.1
    · exact ⟨{e.val.2}ᶜ, isOpen_compl_singleton, h ▸ e.property, fun h ↦ h.2 rfl⟩
    · exact ⟨{e.val.1}ᶜ, isOpen_compl_singleton, h, fun h ↦ h.1 rfl⟩
  let r : ℝ := min t.val (1 - t.val) / 2
  have hr : 0 < r := half_pos (lt_min t.property.1 (sub_pos.mpr t.property.2))
  have h₁ : r < t.val := (half_lt_self (lt_min t.property.1
    (sub_pos.mpr t.property.2))).trans_le (min_le_left _ _)
  have h₂ : t.val < 1 - r := by
    have : r < 1 - t.val := (half_lt_self (lt_min t.property.1
      (sub_pos.mpr t.property.2))).trans_le (min_le_right _ _)
    linarith
  let V := {s : OpenI | r < s.val ∧ s.val < 1 - r}
  have hv : IsOpen V := (isOpen_lt continuous_const continuous_subtypeVal).inter
    (isOpen_lt continuous_subtypeVal continuous_const)
  refine ⟨_, _, isOpen_openLiftWith hU hr, (isOpenEmbedding_edgePt e).isOpenMap V hv,
    hxU, ⟨t, ⟨h₁, h₂⟩, rfl⟩, disjoint_left.mpr ?_⟩
  rintro _ h ⟨s, ⟨hs, hs'⟩, rfl⟩
  rcases h with ⟨_, _, ha, hb⟩ | ⟨_, ht⟩ | ⟨_, ht⟩
  · exact hnotBoth ⟨ha, hb⟩
  · exact lt_asymm ht hs
  · exact lt_asymm ht hs'

/-- The complete arc construction preserves separation on countable traces. -/
public theorem complete (hs : Separates X) : Separates (CompleteArcSpace X) := by
  have := unique hs
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  intro D hd a b hn
  rcases a with x | ⟨e, t⟩ <;> rcases b with y | ⟨f, s⟩
  · obtain ⟨U, V, hu, hv, hx, hy, h⟩ := hs _ (hd.image near) x y (fun he ↦ hn (congrArg vertex he))
    exact ⟨openLiftWith U (1 / 2), openLiftWith V (1 / 2),
      isOpen_openLiftWith hu (by norm_num), isOpen_openLiftWith hv (by norm_num), hx, hy,
      fun z hz hzu hzv ↦ h _ (mem_image_of_mem near hz) (near_mem hzu) (near_mem hzv)⟩
  · obtain ⟨_, _, hu, hv, hx, hy, h⟩ := vertex_edge x f s
    exact ⟨_, _, hu, hv, hx, hy, fun _ _ hw ↦ disjoint_left.mp h hw⟩
  · obtain ⟨_, _, hu, hv, hy, hx, h⟩ := vertex_edge y e t
    exact ⟨_, _, hv, hu, hx, hy, fun _ _ hw ↦ disjoint_left.mp h.symm hw⟩
  · by_cases he : e = f
    · subst f
      obtain ⟨U, V, hu, hv, hx, hy, h⟩ :=
        t2_separation (show t ≠ s from fun h ↦ hn (congrArg (edgePt e) h))
      exact ⟨_, _, (isOpenEmbedding_edgePt e).isOpenMap U hu,
        (isOpenEmbedding_edgePt e).isOpenMap V hv,
        mem_image_of_mem _ hx, mem_image_of_mem _ hy,
        fun _ _ hw ↦ disjoint_left.mp (disjoint_image_of_injective (edgePt_injective e) h) hw⟩
    · refine ⟨_, _, (isOpenEmbedding_edgePt e).isOpen_range,
        (isOpenEmbedding_edgePt f).isOpen_range, mem_range_self t, mem_range_self s, ?_⟩
      rintro _ _ ⟨_, rfl⟩ ⟨_, h⟩
      exact he (edgePt_eq_iff.mp h).1.symm

assert_standard_axioms unique
assert_standard_axioms t2
assert_standard_axioms arcs
assert_standard_axioms local_arcs
assert_standard_axioms complete

end TopologyByExample.CountableArcSeparation
