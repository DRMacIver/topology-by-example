/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Wip.ConnectednessProduct

/-!
# Connectedness properties of sums, countable powers, open extensions and one-point
compactifications

The connectedness properties here are connectedness (`PreconnectedSpace`), path connectedness
(`PathPreconnectedSpace`), local connectedness, local path connectedness, total disconnectedness,
total separatedness and zero-dimensionality.

* **Disjoint sums.** A sum of two nonempty spaces is neither connected nor path connected. For
  the other five properties `X ⊕ Y` has the property if and only if both summands do (Mathlib has
  the instances for local path connectedness and total disconnectedness; the others are added
  here).
* **Countable powers.** `ℕ → X` is connected, path connected, totally disconnected, totally
  separated or zero-dimensional if and only if `X` is. It is locally connected if and only if `X`
  is locally connected and connected, and locally path connected if and only if `X` is locally
  path connected and path connected (from Mathlib's criteria for arbitrary products: all but
  finitely many factors must be connected). None of these needs `X` nonempty.
* **Open extensions.** The open extension of any space is path connected and locally path
  connected (hence connected and locally connected), because its new point lies in every
  nonempty open set. If `X` is nonempty, the open extension is not T₁, so not totally
  disconnected or totally separated, and it is not zero-dimensional.
* **One-point compactifications.** `X` is an open subspace of `OnePoint X`, so local
  connectedness, local path connectedness, total disconnectedness, total separatedness and
  zero-dimensionality pass from `OnePoint X` to `X`. Conversely, the one-point compactification
  of a weakly locally compact zero-dimensional space is zero-dimensional.

## Main statements

* `TopologyByExample.not_preconnectedSpace_sum`, `TopologyByExample.not_pathPreconnectedSpace_sum`,
  `TopologyByExample.locallyConnectedSpace_sum_iff`,
  `TopologyByExample.locallyPathConnectedSpace_sum_iff`,
  `TopologyByExample.totallyDisconnectedSpace_sum_iff`,
  `TopologyByExample.totallySeparatedSpace_sum_iff`,
  `TopologyByExample.zeroDimensionalSpace_sum_iff`;
* `TopologyByExample.preconnectedSpace_pi_nat_iff`,
  `TopologyByExample.pathPreconnectedSpace_pi_nat_iff`,
  `TopologyByExample.locallyConnectedSpace_pi_nat_iff`,
  `TopologyByExample.locallyPathConnectedSpace_pi_nat_iff`,
  `TopologyByExample.totallyDisconnectedSpace_pi_nat_iff`,
  `TopologyByExample.totallySeparatedSpace_pi_nat_iff`,
  `TopologyByExample.zeroDimensionalSpace_pi_nat_iff`;
* `TopologyByExample.OpenExtension.instPathPreconnectedSpace`,
  `TopologyByExample.OpenExtension.instLocallyPathConnectedSpace`,
  `TopologyByExample.OpenExtension.not_totallyDisconnectedSpace`,
  `TopologyByExample.OpenExtension.not_totallySeparatedSpace`,
  `TopologyByExample.OpenExtension.not_zeroDimensionalSpace`;
* `TopologyByExample.zeroDimensionalSpace_onePoint`, and the transfers from `OnePoint X` to `X`:
  `TopologyByExample.locallyConnectedSpace_of_onePoint`,
  `TopologyByExample.locallyPathConnectedSpace_of_onePoint`,
  `TopologyByExample.totallyDisconnectedSpace_of_onePoint`,
  `TopologyByExample.totallySeparatedSpace_of_onePoint`,
  `TopologyByExample.zeroDimensionalSpace_of_onePoint`.

## Tags

disjoint sum, countable power, open extension, one-point compactification, connected,
totally disconnected, zero-dimensional

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### Disjoint sums -/

section Sum

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A sum of two nonempty spaces is not preconnected: a preconnected set lies in one summand. -/
theorem not_preconnectedSpace_sum [Nonempty X] [Nonempty Y] : ¬PreconnectedSpace (X ⊕ Y) :=
  fun _ ↦ by
    rcases Sum.isPreconnected_iff.1 (isPreconnected_univ (α := X ⊕ Y)) with
      ⟨t, -, ht⟩ | ⟨t, -, ht⟩
    · obtain ⟨x, -, hx⟩ := ht.subset (mem_univ (Sum.inr (Classical.arbitrary Y)))
      exact Sum.inl_ne_inr hx
    · obtain ⟨x, -, hx⟩ := ht.subset (mem_univ (Sum.inl (Classical.arbitrary X)))
      exact Sum.inr_ne_inl hx

/-- A sum of two nonempty spaces is not path preconnected. -/
theorem not_pathPreconnectedSpace_sum [Nonempty X] [Nonempty Y] :
    ¬PathPreconnectedSpace (X ⊕ Y) :=
  fun _ ↦ not_preconnectedSpace_sum (X := X) (Y := Y) inferInstance

/-- The image of a clopen set of `X` in `X ⊕ Y` is clopen. -/
theorem isClopen_image_inl {s : Set X} (hs : IsClopen s) : IsClopen (Sum.inl '' s : Set (X ⊕ Y)) :=
  ⟨IsClosedEmbedding.inl.isClosedMap _ hs.isClosed, IsOpenEmbedding.inl.isOpenMap _ hs.isOpen⟩

/-- The image of a clopen set of `Y` in `X ⊕ Y` is clopen. -/
theorem isClopen_image_inr {s : Set Y} (hs : IsClopen s) : IsClopen (Sum.inr '' s : Set (X ⊕ Y)) :=
  ⟨IsClosedEmbedding.inr.isClosedMap _ hs.isClosed, IsOpenEmbedding.inr.isOpenMap _ hs.isOpen⟩

/-- The sum of two locally connected spaces is locally connected. -/
instance [LocallyConnectedSpace X] [LocallyConnectedSpace Y] : LocallyConnectedSpace (X ⊕ Y) :=
  locallyConnectedSpace_iff_isTopologicalBasis_isOpen_isPreconnected.2 <| by
    refine (IsTopologicalBasis.isOpen_isPreconnected (α := X)).sum
      (IsTopologicalBasis.isOpen_isPreconnected (α := Y)) |>.of_isOpen_of_subset
      (fun _ hs ↦ hs.1) ?_
    rintro _ (⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩)
    · exact ⟨IsOpenEmbedding.inl.isOpenMap _ hs.1,
        hs.2.image _ continuous_inl.continuousOn⟩
    · exact ⟨IsOpenEmbedding.inr.isOpenMap _ hs.1,
        hs.2.image _ continuous_inr.continuousOn⟩

/-- A sum of spaces is locally connected if and only if both summands are. -/
theorem locallyConnectedSpace_sum_iff :
    LocallyConnectedSpace (X ⊕ Y) ↔ LocallyConnectedSpace X ∧ LocallyConnectedSpace Y :=
  ⟨fun _ ↦ ⟨(IsOpenEmbedding.inl (X := X) (Y := Y)).locallyConnectedSpace,
      (IsOpenEmbedding.inr (X := X) (Y := Y)).locallyConnectedSpace⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A sum of spaces is locally path connected if and only if both summands are. -/
theorem locallyPathConnectedSpace_sum_iff :
    LocallyPathConnectedSpace (X ⊕ Y) ↔
      LocallyPathConnectedSpace X ∧ LocallyPathConnectedSpace Y :=
  ⟨fun _ ↦ ⟨(IsOpenEmbedding.inl (X := X) (Y := Y)).locallyPathConnectedSpace,
      (IsOpenEmbedding.inr (X := X) (Y := Y)).locallyPathConnectedSpace⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A sum of spaces is totally disconnected if and only if both summands are. -/
theorem totallyDisconnectedSpace_sum_iff :
    TotallyDisconnectedSpace (X ⊕ Y) ↔ TotallyDisconnectedSpace X ∧ TotallyDisconnectedSpace Y :=
  ⟨fun _ ↦ ⟨totallyDisconnectedSpace_of_injective (f := (Sum.inl : X → X ⊕ Y)) continuous_inl
        Sum.inl_injective,
      totallyDisconnectedSpace_of_injective (f := (Sum.inr : Y → X ⊕ Y)) continuous_inr
        Sum.inr_injective⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- The sum of two totally separated spaces is totally separated. -/
instance [TotallySeparatedSpace X] [TotallySeparatedSpace Y] :
    TotallySeparatedSpace (X ⊕ Y) :=
  totallySeparatedSpace_iff_exists_isClopen.2 fun a b hab ↦ by
    rcases a with x | y <;> rcases b with x' | y'
    · obtain ⟨U, hU, hx, hx'⟩ :=
        exists_isClopen_of_totally_separated fun h : x = x' ↦ hab (congrArg _ h)
      exact ⟨Sum.inl '' U, isClopen_image_inl hU, mem_image_of_mem _ hx,
        fun ⟨z, hz, e⟩ ↦ hx' (Sum.inl_injective e ▸ hz)⟩
    · exact ⟨range Sum.inl, isClopen_range_inl, mem_range_self x,
        fun ⟨_, e⟩ ↦ Sum.inl_ne_inr e⟩
    · exact ⟨range Sum.inr, isClopen_range_inr, mem_range_self y,
        fun ⟨_, e⟩ ↦ Sum.inr_ne_inl e⟩
    · obtain ⟨U, hU, hy, hy'⟩ :=
        exists_isClopen_of_totally_separated fun h : y = y' ↦ hab (congrArg _ h)
      exact ⟨Sum.inr '' U, isClopen_image_inr hU, mem_image_of_mem _ hy,
        fun ⟨z, hz, e⟩ ↦ hy' (Sum.inr_injective e ▸ hz)⟩

/-- A sum of spaces is totally separated if and only if both summands are. -/
theorem totallySeparatedSpace_sum_iff :
    TotallySeparatedSpace (X ⊕ Y) ↔ TotallySeparatedSpace X ∧ TotallySeparatedSpace Y :=
  ⟨fun _ ↦ ⟨totallySeparatedSpace_of_injective (f := (Sum.inl : X → X ⊕ Y)) continuous_inl
        Sum.inl_injective,
      totallySeparatedSpace_of_injective (f := (Sum.inr : Y → X ⊕ Y)) continuous_inr
        Sum.inr_injective⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- The sum of two zero-dimensional spaces is zero-dimensional: the images of the clopen sets of
the summands form a base. -/
instance [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] : ZeroDimensionalSpace (X ⊕ Y) :=
  .of_isTopologicalBasis
    (by
      rintro _ (⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩)
      exacts [isClopen_image_inl hs, isClopen_image_inr hs])
    (isTopologicalBasis_isClopen.sum isTopologicalBasis_isClopen)

/-- A sum of spaces is zero-dimensional if and only if both summands are. -/
theorem zeroDimensionalSpace_sum_iff :
    ZeroDimensionalSpace (X ⊕ Y) ↔ ZeroDimensionalSpace X ∧ ZeroDimensionalSpace Y :=
  ⟨fun _ ↦ ⟨zeroDimensionalSpace_of_isInducing (IsEmbedding.inl (X := X) (Y := Y)).isInducing,
      zeroDimensionalSpace_of_isInducing (IsEmbedding.inr (X := X) (Y := Y)).isInducing⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

end Sum

/-! ### Countable powers -/

section PiNat

variable {X : Type*} [TopologicalSpace X]

/-- A countable power `ℕ → X` is preconnected if and only if `X` is. -/
theorem preconnectedSpace_pi_nat_iff : PreconnectedSpace (ℕ → X) ↔ PreconnectedSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with _ | _
  · exact preconnectedSpace_of_subsingleton
  · exact preconnectedSpace_of_surjective (f := fun p : ℕ → X ↦ p 0) (Function.surjective_eval 0)
      (continuous_apply 0)

/-- A countable power `ℕ → X` is path preconnected if and only if `X` is. -/
theorem pathPreconnectedSpace_pi_nat_iff :
    PathPreconnectedSpace (ℕ → X) ↔ PathPreconnectedSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with _ | _
  · infer_instance
  · exact pathPreconnectedSpace_of_surjective (f := fun p : ℕ → X ↦ p 0)
      (Function.surjective_eval 0) (continuous_apply 0)

/-- A countable power `ℕ → X` is locally connected if and only if `X` is locally connected and
preconnected: all but finitely many factors of a locally connected product are preconnected. -/
theorem locallyConnectedSpace_pi_nat_iff :
    LocallyConnectedSpace (ℕ → X) ↔ LocallyConnectedSpace X ∧ PreconnectedSpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact iff_of_true inferInstance ⟨inferInstance, preconnectedSpace_of_subsingleton⟩
  rw [Pi.locallyConnectedSpace_iff, or_iff_right (not_isEmpty_of_nonempty _)]
  refine ⟨fun ⟨h, hfin⟩ ↦ ⟨h 0, by_contra fun hc ↦ infinite_univ (hfin.subset fun _ _ ↦ hc)⟩,
    fun ⟨h, hc⟩ ↦ ⟨fun _ ↦ h, finite_empty.subset fun _ h ↦ h hc⟩⟩

/-- A countable power `ℕ → X` is locally path connected if and only if `X` is locally path
connected and path preconnected. -/
theorem locallyPathConnectedSpace_pi_nat_iff :
    LocallyPathConnectedSpace (ℕ → X) ↔
      LocallyPathConnectedSpace X ∧ PathPreconnectedSpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact iff_of_true inferInstance ⟨inferInstance, inferInstance⟩
  rw [Pi.locallyPathConnectedSpace_iff, or_iff_right (not_isEmpty_of_nonempty _),
    pathPreconnectedSpace_iff_pathConnectedSpace]
  refine ⟨fun ⟨h, hfin⟩ ↦ ⟨h 0, by_contra fun hc ↦ infinite_univ (hfin.subset fun _ _ ↦ hc)⟩,
    fun ⟨h, hc⟩ ↦ ⟨fun _ ↦ h, finite_empty.subset fun _ h ↦ h hc⟩⟩

/-- A countable power `ℕ → X` is totally disconnected if and only if `X` is. -/
theorem totallyDisconnectedSpace_pi_nat_iff :
    TotallyDisconnectedSpace (ℕ → X) ↔ TotallyDisconnectedSpace X :=
  ⟨fun _ ↦ totallyDisconnectedSpace_of_injective isEmbedding_const_pi_nat.continuous
    isEmbedding_const_pi_nat.injective, fun _ ↦ inferInstance⟩

/-- A countable power `ℕ → X` is totally separated if and only if `X` is. -/
theorem totallySeparatedSpace_pi_nat_iff :
    TotallySeparatedSpace (ℕ → X) ↔ TotallySeparatedSpace X :=
  ⟨fun _ ↦ totallySeparatedSpace_of_injective isEmbedding_const_pi_nat.continuous
    isEmbedding_const_pi_nat.injective, fun _ ↦ inferInstance⟩

/-- A countable power `ℕ → X` is zero-dimensional if and only if `X` is. -/
theorem zeroDimensionalSpace_pi_nat_iff :
    ZeroDimensionalSpace (ℕ → X) ↔ ZeroDimensionalSpace X :=
  ⟨fun _ ↦ zeroDimensionalSpace_of_isInducing isEmbedding_const_pi_nat.isInducing,
    fun _ ↦ inferInstance⟩

end PiNat

/-! ### Open extensions -/

namespace OpenExtension

variable {X : Type*} [TopologicalSpace X]

/-- The open extension of any space is path preconnected: the new point specializes to every
point, so it is joined to every point by a path. -/
instance instPathPreconnectedSpace : PathPreconnectedSpace (OpenExtension X) :=
  pathPreconnectedSpace_of_forall_specializes point point_specializes

/-- The open extension of any space is locally path connected: every neighbourhood of a point
contains the new point, so it is path connected. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace (OpenExtension X) :=
  locallyPathConnectedSpace_of_forall_specializes point point_specializes

/-- The open extension of a nonempty space is not totally disconnected: it is not T₁. -/
theorem not_totallyDisconnectedSpace [Nonempty X] :
    ¬TotallyDisconnectedSpace (OpenExtension X) :=
  fun _ ↦ not_t1Space (X := X) inferInstance

/-- The open extension of a nonempty space is not totally separated. -/
theorem not_totallySeparatedSpace [Nonempty X] : ¬TotallySeparatedSpace (OpenExtension X) :=
  fun _ ↦ not_totallyDisconnectedSpace (X := X) inferInstance

/-- The open extension of a nonempty space is not zero-dimensional: being connected, it would be
indiscrete, but the new point is a nonempty open set other than the whole space. -/
theorem not_zeroDimensionalSpace [Nonempty X] : ¬ZeroDimensionalSpace (OpenExtension X) :=
  fun _ ↦ by
    have := indiscreteTopology_of_preconnectedSpace (X := OpenExtension X)
    rcases (IndiscreteTopology.isOpen_iff _).1 (isOpen_singleton_point (X := X)) with h | h
    · exact (singleton_nonempty _).ne_empty h
    · exact some_ne_point (Classical.arbitrary X) (h ▸ mem_univ _ : _ ∈ ({point} : Set _))

end OpenExtension

/-! ### One-point compactifications -/

section OnePoint

variable {X : Type*} [TopologicalSpace X]

/-- If `OnePoint X` is locally connected, so is `X`, an open subspace. -/
theorem locallyConnectedSpace_of_onePoint [LocallyConnectedSpace (OnePoint X)] :
    LocallyConnectedSpace X :=
  OnePoint.isOpenEmbedding_coe.locallyConnectedSpace

/-- If `OnePoint X` is locally path connected, so is `X`, an open subspace. -/
theorem locallyPathConnectedSpace_of_onePoint [LocallyPathConnectedSpace (OnePoint X)] :
    LocallyPathConnectedSpace X :=
  OnePoint.isOpenEmbedding_coe.locallyPathConnectedSpace

/-- If `OnePoint X` is totally disconnected, so is `X`, a subspace. -/
theorem totallyDisconnectedSpace_of_onePoint [TotallyDisconnectedSpace (OnePoint X)] :
    TotallyDisconnectedSpace X :=
  totallyDisconnectedSpace_of_injective OnePoint.continuous_coe OnePoint.coe_injective

/-- If `OnePoint X` is totally separated, so is `X`, a subspace. -/
theorem totallySeparatedSpace_of_onePoint [TotallySeparatedSpace (OnePoint X)] :
    TotallySeparatedSpace X :=
  totallySeparatedSpace_of_injective OnePoint.continuous_coe OnePoint.coe_injective

/-- If `OnePoint X` is zero-dimensional, so is `X`, a subspace. -/
theorem zeroDimensionalSpace_of_onePoint [ZeroDimensionalSpace (OnePoint X)] :
    ZeroDimensionalSpace X :=
  zeroDimensionalSpace_of_isInducing OnePoint.isOpenEmbedding_coe.isInducing

/-- In a weakly locally compact zero-dimensional space, every open set contains a compact clopen
neighbourhood of each of its points. -/
theorem exists_isCompact_isClopen_mem_of_isOpen [ZeroDimensionalSpace X]
    [WeaklyLocallyCompactSpace X] {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ V : Set X, IsCompact V ∧ IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  obtain ⟨K, hK, hxK⟩ := exists_compact_mem_nhds x
  obtain ⟨V, hV, hxV, hVU⟩ := exists_isClopen_mem_of_isOpen (hU.inter isOpen_interior)
    ⟨hx, mem_interior_iff_mem_nhds.2 hxK⟩
  exact ⟨V, hK.of_isClosed_subset hV.isClosed (hVU.trans (inter_subset_right.trans
    interior_subset)), hV, hxV, hVU.trans inter_subset_left⟩

/-- The image in `OnePoint X` of a compact clopen set of `X` is clopen. -/
theorem OnePoint.isClopen_image_coe {V : Set X} (hc : IsCompact V) (hV : IsClopen V) :
    IsClopen ((↑) '' V : Set (OnePoint X)) :=
  ⟨OnePoint.isClosed_image_coe.2 ⟨hV.isClosed, hc⟩,
    OnePoint.isOpenEmbedding_coe.isOpenMap _ hV.isOpen⟩

/-- The one-point compactification of a weakly locally compact zero-dimensional space is
zero-dimensional. At a point of `X`, the images of the compact clopen neighbourhoods form a base.
At the new point, a neighbourhood is the complement of a compact set, which is covered by
finitely many compact clopen sets; the complement of the image of their union is a clopen
neighbourhood of the new point inside the given one. -/
instance zeroDimensionalSpace_onePoint [ZeroDimensionalSpace X] [WeaklyLocallyCompactSpace X] :
    ZeroDimensionalSpace (OnePoint X) := by
  refine .of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ hs ↦ hs) <|
    isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun z U hz hU ↦ ?_
  induction z using OnePoint.rec with
  | infty =>
    rw [OnePoint.isOpen_iff_of_mem hz] at hU
    choose V hVc hV hxV _ using fun x : X ↦
      exists_isCompact_isClopen_mem_of_isOpen isOpen_univ (mem_univ x)
    obtain ⟨t, ht⟩ := hU.2.elim_finite_subcover V (fun x ↦ (hV x).isOpen)
      fun x _ ↦ mem_iUnion.2 ⟨x, hxV x⟩
    have hWc : IsCompact (⋃ i ∈ t, V i) := t.isCompact_biUnion fun i _ ↦ hVc i
    have hW : IsClopen (⋃ i ∈ t, V i) := t.finite_toSet.isClopen_biUnion fun i _ ↦ hV i
    refine ⟨((↑) '' ⋃ i ∈ t, V i)ᶜ, (OnePoint.isClopen_image_coe hWc hW).compl,
      fun ⟨_, _, h⟩ ↦ OnePoint.coe_ne_infty _ h, fun w hw ↦ ?_⟩
    induction w using OnePoint.rec with
    | infty => exact hz
    | coe y => exact not_not.1 fun hy ↦ hw (mem_image_of_mem _ (ht hy))
  | coe x =>
    obtain ⟨V, hVc, hV, hxV, hVU⟩ := exists_isCompact_isClopen_mem_of_isOpen
      (hU.preimage OnePoint.continuous_coe) hz
    exact ⟨(↑) '' V, OnePoint.isClopen_image_coe hVc hV, mem_image_of_mem _ hxV,
      image_subset_iff.2 hVU⟩

end OnePoint

end TopologyByExample
