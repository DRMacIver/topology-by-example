/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Maps.Basic
public import TopologyByExample.Theorems.GridProperties

/-!
# The open extension of a space

The *open extension* of a topological space `X` is `X` with one new point `p` adjoined, whose
open sets are the open sets of `X` together with the whole space. Equivalently, a set is open if
its trace on `X` is open and it is the whole space as soon as it contains `p`.

So the only neighbourhood of the new point is the whole space, and the new point is closed. `X`
sits inside the open extension as an open subspace, dense when `X` is nonempty, and the closed
sets are the empty set and the sets containing the new point whose trace on `X` is closed. Every
point specialises to the new point, so the new point lies in the closure of every nonempty set:
the open extension is compact and ultraconnected, whatever `X` is.

The name records that `X` is an open subspace of its open extension, and that the open sets other
than the whole space are exactly the open sets of `X`. The companion construction is
`TopologyByExample.ClosedExtension`, where the new point is open and lies in every nonempty open
set, and `X` is a closed subspace. The excluded point topologies are the open extensions of
discrete spaces.

## Main definitions

* `TopologyByExample.OpenExtension X`: the open extension of `X`, with its topology.
* `TopologyByExample.OpenExtension.point`: the new point.
* `TopologyByExample.OpenExtension.some`: the inclusion of `X`, also available as a coercion.

## Main statements

* `TopologyByExample.OpenExtension.isOpen_iff`, `TopologyByExample.OpenExtension.isClosed_iff`:
  the open and the closed sets.
* `TopologyByExample.OpenExtension.isOpenEmbedding_some`: `X` is an open subspace, and
  `TopologyByExample.OpenExtension.denseRange_some`: a dense one if `X` is nonempty.
* `TopologyByExample.OpenExtension.nhds_point`: the only neighbourhood of the new point is the
  whole space, so every sequence converges to it
  (`TopologyByExample.OpenExtension.tendsto_nhds_point`);
  `TopologyByExample.OpenExtension.nhds_some`: the neighbourhoods of a point of `X` are those
  in `X`.
* `TopologyByExample.OpenExtension.isClosed_singleton_point`,
  `TopologyByExample.OpenExtension.point_mem_closure`: the new point is closed and lies in the
  closure of every nonempty set.
* `TopologyByExample.OpenExtension.specializes_point`,
  `TopologyByExample.OpenExtension.point_specializes_iff`,
  `TopologyByExample.OpenExtension.some_specializes_some_iff`: the specialisation order is that
  of `X` with the new point added on top.
* `TopologyByExample.OpenExtension.instCompactSpace`,
  `TopologyByExample.OpenExtension.instUltraconnectedSpace`: the open extension of any space is
  compact and ultraconnected.
* `TopologyByExample.OpenExtension.t0Space_iff`,
  `TopologyByExample.OpenExtension.alexandrovDiscrete_iff`: it is T₀, or Alexandrov, exactly when
  `X` is; `TopologyByExample.OpenExtension.not_t1Space`: it is not T₁ if `X` is nonempty.

## References

The construction is the open extension of Steen and Seebach, *Counterexamples in Topology*,
Example 16, item 8.

## Tags

open extension, excluded point, adjoining a point

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The open extension of `X`: `X` with one new point adjoined, whose open sets are the open sets
of `X` and the whole space. The topology is the instance `OpenExtension.instTopologicalSpace`. -/
def OpenExtension (X : Type*) : Type _ := Option X

namespace OpenExtension

variable {X : Type*}

/-- The new point of the open extension. -/
@[match_pattern] def point : OpenExtension X := Option.none

/-- The inclusion of `X` in its open extension. -/
@[coe, match_pattern] def some : X → OpenExtension X := Option.some

/-- The points of `X` are points of its open extension. -/
instance : CoeTC X (OpenExtension X) := ⟨some⟩

/-- The open extension always has a point, the new one. -/
instance : Inhabited (OpenExtension X) := ⟨point⟩

/-- Recursor for `OpenExtension` using the forms `point` and `↑x`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : OpenExtension X → Sort*} (point : C point) (coe : ∀ x : X, C x) :
    ∀ z : OpenExtension X, C z
  | Option.none => point
  | Option.some x => coe x

/-- The inclusion of `X` in its open extension is injective. -/
theorem some_injective : Function.Injective (some : X → OpenExtension X) :=
  Option.some_injective X

/-- Two points of `X` are equal in the open extension if and only if they are equal. -/
@[simp, norm_cast]
theorem some_inj {x y : X} : (x : OpenExtension X) = y ↔ x = y :=
  some_injective.eq_iff

/-- A point of `X` is not the new point. -/
@[simp]
theorem some_ne_point (x : X) : (x : OpenExtension X) ≠ point :=
  nofun

/-- The new point is not a point of `X`. -/
@[simp]
theorem point_ne_some (x : X) : point ≠ (x : OpenExtension X) :=
  nofun

/-- The points of `X` are exactly the points other than the new one. -/
theorem range_some : range (some : X → OpenExtension X) = {point}ᶜ := by
  ext z
  cases z with
  | point => simp
  | coe x => simp

/-- The trace on `X` of the image of a set of `X` is the set. -/
@[simp]
theorem preimage_some_image_some (s : Set X) :
    some ⁻¹' (some '' s : Set (OpenExtension X)) = s :=
  some_injective.preimage_image s

/-- A set not containing the new point is the image of its trace on `X`. -/
theorem image_some_preimage_some {s : Set (OpenExtension X)} (hs : point ∉ s) :
    some '' (some ⁻¹' s) = s := by
  rw [image_preimage_eq_inter_range, range_some, inter_eq_left]
  exact fun z hz hzp ↦ hs (mem_singleton_iff.1 hzp ▸ hz)

/-- The open extension of a countable type is countable. -/
instance [Countable X] : Countable (OpenExtension X) :=
  inferInstanceAs (Countable (Option X))

/-- The open extension of an uncountable type is uncountable. -/
instance [Uncountable X] : Uncountable (OpenExtension X) :=
  some_injective.uncountable

/-- The open extension of a nonempty type has two points. -/
instance [Nonempty X] : Nontrivial (OpenExtension X) :=
  ⟨⟨point, some (Classical.arbitrary X), point_ne_some _⟩⟩

/-- The open extension of `X` is countable if and only if `X` is. -/
theorem countable_iff : Countable (OpenExtension X) ↔ Countable X :=
  ⟨fun _ ↦ some_injective.countable, fun _ ↦ inferInstance⟩

variable [TopologicalSpace X]

/-- The topology of the open extension: a set is open if its trace on `X` is open and it is the
whole space whenever it contains the new point. -/
instance instTopologicalSpace : TopologicalSpace (OpenExtension X) where
  IsOpen s := IsOpen (some ⁻¹' s) ∧ (point ∈ s → s = univ)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ rfl⟩
  isOpen_inter s t hs ht :=
    ⟨hs.1.inter ht.1, fun ⟨hps, hpt⟩ ↦ by rw [hs.2 hps, ht.2 hpt, inter_univ]⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨s, hs, hp⟩ ↦ eq_univ_of_univ_subset ((hS s hs).2 hp ▸ subset_sUnion_of_mem hs)⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ (hS s hs).1

/-- A set is open if and only if its trace on `X` is open and, if it contains the new point, it is
the whole space. -/
theorem isOpen_iff {s : Set (OpenExtension X)} :
    IsOpen s ↔ IsOpen (some ⁻¹' s) ∧ (point ∈ s → s = univ) :=
  Iff.rfl

/-- A set not containing the new point is open if and only if its trace on `X` is open. -/
theorem isOpen_iff_of_point_notMem {s : Set (OpenExtension X)} (hs : point ∉ s) :
    IsOpen s ↔ IsOpen (some ⁻¹' s) :=
  ⟨And.left, fun h ↦ ⟨h, fun hp ↦ absurd hp hs⟩⟩

/-- An open set containing the new point is the whole space. -/
theorem eq_univ_of_isOpen_of_point_mem {s : Set (OpenExtension X)} (hs : IsOpen s)
    (hp : point ∈ s) : s = univ :=
  hs.2 hp

/-- The image of an open set of `X` is open. -/
theorem isOpen_image_some {U : Set X} (hU : IsOpen U) :
    IsOpen (some '' U : Set (OpenExtension X)) :=
  (isOpen_iff_of_point_notMem (by simp)).2 (by simpa using hU)

/-- The points of `X` form an open set. -/
theorem isOpen_range_some : IsOpen (range (some : X → OpenExtension X)) := by
  simpa using isOpen_image_some (X := X) isOpen_univ

/-- The new point is closed. -/
theorem isClosed_singleton_point : IsClosed ({point} : Set (OpenExtension X)) := by
  rw [← isOpen_compl_iff, ← range_some]
  exact isOpen_range_some

/-- A set is closed if and only if its trace on `X` is closed and, if it is nonempty, it contains
the new point. -/
theorem isClosed_iff {s : Set (OpenExtension X)} :
    IsClosed s ↔ IsClosed (some ⁻¹' s) ∧ (s.Nonempty → point ∈ s) := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, isOpen_compl_iff, mem_compl_iff,
    compl_eq_univ_sdiff, sdiff_eq_left, univ_disjoint, ← not_imp_not, not_not,
    ← not_nonempty_iff_eq_empty, not_not]

/-- A nonempty closed set contains the new point. -/
theorem point_mem_of_isClosed {s : Set (OpenExtension X)} (hs : IsClosed s) (hne : s.Nonempty) :
    point ∈ s :=
  (isClosed_iff.1 hs).2 hne

/-- The inclusion of `X` in its open extension is continuous. -/
theorem continuous_some : Continuous (some : X → OpenExtension X) :=
  ⟨fun _ hs ↦ hs.1⟩

/-- The inclusion of `X` in its open extension is an open map. -/
theorem isOpenMap_some : IsOpenMap (some : X → OpenExtension X) :=
  fun _ hU ↦ isOpen_image_some hU

/-- `X` is an open subspace of its open extension. -/
theorem isOpenEmbedding_some : IsOpenEmbedding (some : X → OpenExtension X) :=
  .of_continuous_injective_isOpenMap continuous_some some_injective isOpenMap_some

/-- `X` is a subspace of its open extension. -/
theorem isEmbedding_some : IsEmbedding (some : X → OpenExtension X) :=
  isOpenEmbedding_some.isEmbedding

/-- A set is a neighbourhood of the new point if and only if it is the whole space. -/
theorem mem_nhds_point {s : Set (OpenExtension X)} :
    s ∈ 𝓝 (point : OpenExtension X) ↔ s = univ :=
  ⟨fun hs ↦ let ⟨_, hts, ht, hpt⟩ := mem_nhds_iff.1 hs; eq_univ_of_univ_subset (ht.2 hpt ▸ hts),
    fun hs ↦ hs ▸ univ_mem⟩

/-- The only neighbourhood of the new point is the whole space. -/
theorem nhds_point : 𝓝 (point : OpenExtension X) = ⊤ :=
  Filter.ext fun _ ↦ mem_nhds_point.trans mem_top.symm

/-- Every map converges to the new point, along any filter. -/
theorem tendsto_nhds_point {α : Type*} (f : Filter α) (u : α → OpenExtension X) :
    Tendsto u f (𝓝 point) := by
  rw [nhds_point]
  exact le_top

/-- The neighbourhoods of a point of `X` in the open extension are the images of its
neighbourhoods in `X`. -/
theorem nhds_some (x : X) : 𝓝 (x : OpenExtension X) = map some (𝓝 x) :=
  (isOpenEmbedding_some.map_nhds_eq x).symm

/-- The new point lies in the closure of every nonempty set. -/
theorem point_mem_closure {s : Set (OpenExtension X)} (hs : s.Nonempty) :
    point ∈ closure s :=
  mem_closure_iff.2 fun _ ho hp ↦ by rwa [eq_univ_of_isOpen_of_point_mem ho hp, univ_inter]

/-- The closure of the new point is the new point. -/
theorem closure_singleton_point : closure ({point} : Set (OpenExtension X)) = {point} :=
  isClosed_singleton_point.closure_eq

/-- Every point specialises to the new point. -/
theorem specializes_point (z : OpenExtension X) : z ⤳ point :=
  specializes_iff_mem_closure.2 (point_mem_closure (singleton_nonempty z))

/-- The new point specialises only to itself. -/
theorem point_specializes_iff {z : OpenExtension X} : point ⤳ z ↔ z = point := by
  rw [specializes_iff_mem_closure, closure_singleton_point, mem_singleton_iff]

/-- Two points of `X` are related by specialisation in the open extension exactly as in `X`. -/
theorem some_specializes_some_iff {x y : X} : (x : OpenExtension X) ⤳ y ↔ x ⤳ y :=
  isEmbedding_some.isInducing.specializes_iff

/-- If `X` is nonempty, its points are dense in the open extension. -/
theorem denseRange_some [Nonempty X] : DenseRange (some : X → OpenExtension X) := by
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun z ↦ ?_)
  cases z with
  | point => exact point_mem_closure (range_nonempty _)
  | coe x => exact subset_closure (mem_range_self x)

/-- The open extension of a nonempty space is not T₁: a point of `X` specialises to the new
point. -/
theorem not_t1Space [Nonempty X] : ¬T1Space (OpenExtension X) := fun _ ↦
  some_ne_point (Classical.arbitrary X) (specializes_point _).eq

/-- The open extension of any space is compact: the only open set containing the new point is
the whole space. -/
instance instCompactSpace : CompactSpace (OpenExtension X) :=
  ⟨fun f hf _ ↦ ⟨point, mem_univ _, by rw [ClusterPt, nhds_point, top_inf_eq]; exact hf⟩⟩

/-- The open extension of any space is ultraconnected: the new point lies in the closure of
every point. -/
instance instUltraconnectedSpace : UltraconnectedSpace (OpenExtension X) :=
  ⟨fun x y ↦ ⟨point, point_mem_closure (singleton_nonempty x),
    point_mem_closure (singleton_nonempty y)⟩⟩

/-- The open extension is T₀ if `X` is. -/
instance [T0Space X] : T0Space (OpenExtension X) := by
  refine (t0Space_iff_inseparable _).2 fun a b h ↦ ?_
  cases a with
  | point => exact (point_specializes_iff.1 h.specializes).symm
  | coe x =>
    cases b with
    | point => exact point_specializes_iff.1 h.specializes'
    | coe y => exact congrArg some (isEmbedding_some.isInducing.inseparable_iff.1 h).eq

/-- The open extension is T₀ if and only if `X` is. -/
theorem t0Space_iff : T0Space (OpenExtension X) ↔ T0Space X :=
  ⟨fun _ ↦ isEmbedding_some.t0Space, fun _ ↦ inferInstance⟩

/-- The open extension of an Alexandrov space is Alexandrov: an intersection of open sets is the
whole space if they all are, and otherwise misses the new point and has open trace on `X`. -/
instance [AlexandrovDiscrete X] : AlexandrovDiscrete (OpenExtension X) where
  isOpen_sInter S hS := by
    refine ⟨?_, fun hp ↦ sInter_eq_univ.2 fun s hs ↦
      eq_univ_of_isOpen_of_point_mem (hS s hs) (hp s hs)⟩
    rw [preimage_sInter]
    exact isOpen_iInter₂ fun s hs ↦ (hS s hs).1

/-- The open extension is Alexandrov if and only if `X` is. -/
theorem alexandrovDiscrete_iff : AlexandrovDiscrete (OpenExtension X) ↔ AlexandrovDiscrete X :=
  ⟨fun _ ↦ isEmbedding_some.isInducing.alexandrovDiscrete, fun _ ↦ inferInstance⟩

end OpenExtension

end TopologyByExample
