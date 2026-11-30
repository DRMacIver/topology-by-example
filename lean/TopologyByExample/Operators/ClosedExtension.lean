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
# The closed extension of a space

The *closed extension* of a topological space `X` is `X` with one new point `p` adjoined, whose
open sets are the open sets of `X` together with the whole space. Equivalently, a set is open if
its trace on `X` is open and it is the whole space as soon as it contains `p`.

So the only neighbourhood of the new point is the whole space, and the new point is closed. `X`
sits inside the closed extension as an open subspace, dense when `X` is nonempty, and the closed
sets are the empty set and the sets containing the new point whose trace on `X` is closed. Every
point specialises to the new point, so the new point lies in the closure of every nonempty set:
the closed extension is compact and ultraconnected, whatever `X` is.

This is the companion of `TopologyByExample.OpenExtension`, where the new point is open and lies in
every nonempty open set. The names here follow the character of the new point. Steen and Seebach
name the two constructions the other way round, after which sets of `X` keep their character: what
is called the closed extension here is their *open extension* (the open sets of `X` stay open), and
`TopologyByExample.OpenExtension` is their *closed extension*.

## Main definitions

* `TopologyByExample.ClosedExtension X`: the closed extension of `X`, with its topology.
* `TopologyByExample.ClosedExtension.point`: the new point.
* `TopologyByExample.ClosedExtension.some`: the inclusion of `X`, also available as a coercion.

## Main statements

* `TopologyByExample.ClosedExtension.isOpen_iff`, `TopologyByExample.ClosedExtension.isClosed_iff`:
  the open and the closed sets.
* `TopologyByExample.ClosedExtension.isOpenEmbedding_some`: `X` is an open subspace, and
  `TopologyByExample.ClosedExtension.denseRange_some`: a dense one if `X` is nonempty.
* `TopologyByExample.ClosedExtension.nhds_point`: the only neighbourhood of the new point is the
  whole space, so every sequence converges to it
  (`TopologyByExample.ClosedExtension.tendsto_nhds_point`);
  `TopologyByExample.ClosedExtension.nhds_some`: the neighbourhoods of a point of `X` are those
  in `X`.
* `TopologyByExample.ClosedExtension.isClosed_singleton_point`,
  `TopologyByExample.ClosedExtension.point_mem_closure`: the new point is closed and lies in the
  closure of every nonempty set.
* `TopologyByExample.ClosedExtension.specializes_point`,
  `TopologyByExample.ClosedExtension.point_specializes_iff`,
  `TopologyByExample.ClosedExtension.some_specializes_some_iff`: the specialisation order is that
  of `X` with the new point added on top.
* `TopologyByExample.ClosedExtension.instCompactSpace`,
  `TopologyByExample.ClosedExtension.instUltraconnectedSpace`: the closed extension of any space is
  compact and ultraconnected.
* `TopologyByExample.ClosedExtension.t0Space_iff`,
  `TopologyByExample.ClosedExtension.alexandrovDiscrete_iff`: it is T₀, or Alexandrov, exactly when
  `X` is; `TopologyByExample.ClosedExtension.not_t1Space`: it is not T₁ if `X` is nonempty.

## References

The construction is the open extension topology of Steen and Seebach, *Counterexamples in
Topology*, Example 16, item 8.

## Tags

closed extension, open extension, excluded point, adjoining a point

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The closed extension of `X`: `X` with one new point adjoined, whose open sets are the open sets
of `X` and the whole space. The topology is the instance `ClosedExtension.instTopologicalSpace`. -/
def ClosedExtension (X : Type*) : Type _ := Option X

namespace ClosedExtension

variable {X : Type*}

/-- The new point of the closed extension. -/
@[match_pattern] def point : ClosedExtension X := Option.none

/-- The inclusion of `X` in its closed extension. -/
@[coe, match_pattern] def some : X → ClosedExtension X := Option.some

/-- The points of `X` are points of its closed extension. -/
instance : CoeTC X (ClosedExtension X) := ⟨some⟩

/-- The closed extension always has a point, the new one. -/
instance : Inhabited (ClosedExtension X) := ⟨point⟩

/-- Recursor for `ClosedExtension` using the forms `point` and `↑x`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : ClosedExtension X → Sort*} (point : C point) (coe : ∀ x : X, C x) :
    ∀ z : ClosedExtension X, C z
  | Option.none => point
  | Option.some x => coe x

/-- The inclusion of `X` in its closed extension is injective. -/
theorem some_injective : Function.Injective (some : X → ClosedExtension X) :=
  Option.some_injective X

/-- Two points of `X` are equal in the closed extension if and only if they are equal. -/
@[simp, norm_cast]
theorem some_inj {x y : X} : (x : ClosedExtension X) = y ↔ x = y :=
  some_injective.eq_iff

/-- A point of `X` is not the new point. -/
@[simp]
theorem some_ne_point (x : X) : (x : ClosedExtension X) ≠ point :=
  nofun

/-- The new point is not a point of `X`. -/
@[simp]
theorem point_ne_some (x : X) : point ≠ (x : ClosedExtension X) :=
  nofun

/-- The points of `X` are exactly the points other than the new one. -/
theorem range_some : range (some : X → ClosedExtension X) = {point}ᶜ := by
  ext z
  cases z with
  | point => simp
  | coe x => simp

/-- The trace on `X` of the image of a set of `X` is the set. -/
@[simp]
theorem preimage_some_image_some (s : Set X) :
    some ⁻¹' (some '' s : Set (ClosedExtension X)) = s :=
  some_injective.preimage_image s

/-- A set not containing the new point is the image of its trace on `X`. -/
theorem image_some_preimage_some {s : Set (ClosedExtension X)} (hs : point ∉ s) :
    some '' (some ⁻¹' s) = s := by
  rw [image_preimage_eq_inter_range, range_some, inter_eq_left]
  exact fun z hz hzp ↦ hs (mem_singleton_iff.1 hzp ▸ hz)

/-- The closed extension of a countable type is countable. -/
instance [Countable X] : Countable (ClosedExtension X) :=
  inferInstanceAs (Countable (Option X))

/-- The closed extension of an uncountable type is uncountable. -/
instance [Uncountable X] : Uncountable (ClosedExtension X) :=
  some_injective.uncountable

/-- The closed extension of a nonempty type has two points. -/
instance [Nonempty X] : Nontrivial (ClosedExtension X) :=
  ⟨⟨point, some (Classical.arbitrary X), point_ne_some _⟩⟩

/-- The closed extension of `X` is countable if and only if `X` is. -/
theorem countable_iff : Countable (ClosedExtension X) ↔ Countable X :=
  ⟨fun _ ↦ some_injective.countable, fun _ ↦ inferInstance⟩

variable [TopologicalSpace X]

/-- The topology of the closed extension: a set is open if its trace on `X` is open and it is the
whole space whenever it contains the new point. -/
instance instTopologicalSpace : TopologicalSpace (ClosedExtension X) where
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
theorem isOpen_iff {s : Set (ClosedExtension X)} :
    IsOpen s ↔ IsOpen (some ⁻¹' s) ∧ (point ∈ s → s = univ) :=
  Iff.rfl

/-- A set not containing the new point is open if and only if its trace on `X` is open. -/
theorem isOpen_iff_of_point_notMem {s : Set (ClosedExtension X)} (hs : point ∉ s) :
    IsOpen s ↔ IsOpen (some ⁻¹' s) :=
  ⟨And.left, fun h ↦ ⟨h, fun hp ↦ absurd hp hs⟩⟩

/-- An open set containing the new point is the whole space. -/
theorem eq_univ_of_isOpen_of_point_mem {s : Set (ClosedExtension X)} (hs : IsOpen s)
    (hp : point ∈ s) : s = univ :=
  hs.2 hp

/-- The image of an open set of `X` is open. -/
theorem isOpen_image_some {U : Set X} (hU : IsOpen U) :
    IsOpen (some '' U : Set (ClosedExtension X)) :=
  (isOpen_iff_of_point_notMem (by simp)).2 (by simpa using hU)

/-- The points of `X` form an open set. -/
theorem isOpen_range_some : IsOpen (range (some : X → ClosedExtension X)) := by
  simpa using isOpen_image_some (X := X) isOpen_univ

/-- The new point is closed. -/
theorem isClosed_singleton_point : IsClosed ({point} : Set (ClosedExtension X)) := by
  rw [← isOpen_compl_iff, ← range_some]
  exact isOpen_range_some

/-- A set is closed if and only if its trace on `X` is closed and, if it is nonempty, it contains
the new point. -/
theorem isClosed_iff {s : Set (ClosedExtension X)} :
    IsClosed s ↔ IsClosed (some ⁻¹' s) ∧ (s.Nonempty → point ∈ s) := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, isOpen_compl_iff, mem_compl_iff,
    compl_eq_univ_sdiff, sdiff_eq_left, univ_disjoint, ← not_imp_not, not_not,
    ← not_nonempty_iff_eq_empty, not_not]

/-- A nonempty closed set contains the new point. -/
theorem point_mem_of_isClosed {s : Set (ClosedExtension X)} (hs : IsClosed s) (hne : s.Nonempty) :
    point ∈ s :=
  (isClosed_iff.1 hs).2 hne

/-- The inclusion of `X` in its closed extension is continuous. -/
theorem continuous_some : Continuous (some : X → ClosedExtension X) :=
  ⟨fun _ hs ↦ hs.1⟩

/-- The inclusion of `X` in its closed extension is an open map. -/
theorem isOpenMap_some : IsOpenMap (some : X → ClosedExtension X) :=
  fun _ hU ↦ isOpen_image_some hU

/-- `X` is an open subspace of its closed extension. -/
theorem isOpenEmbedding_some : IsOpenEmbedding (some : X → ClosedExtension X) :=
  .of_continuous_injective_isOpenMap continuous_some some_injective isOpenMap_some

/-- `X` is a subspace of its closed extension. -/
theorem isEmbedding_some : IsEmbedding (some : X → ClosedExtension X) :=
  isOpenEmbedding_some.isEmbedding

/-- A set is a neighbourhood of the new point if and only if it is the whole space. -/
theorem mem_nhds_point {s : Set (ClosedExtension X)} :
    s ∈ 𝓝 (point : ClosedExtension X) ↔ s = univ :=
  ⟨fun hs ↦ let ⟨_, hts, ht, hpt⟩ := mem_nhds_iff.1 hs; eq_univ_of_univ_subset (ht.2 hpt ▸ hts),
    fun hs ↦ hs ▸ univ_mem⟩

/-- The only neighbourhood of the new point is the whole space. -/
theorem nhds_point : 𝓝 (point : ClosedExtension X) = ⊤ :=
  Filter.ext fun _ ↦ mem_nhds_point.trans mem_top.symm

/-- Every map converges to the new point, along any filter. -/
theorem tendsto_nhds_point {α : Type*} (f : Filter α) (u : α → ClosedExtension X) :
    Tendsto u f (𝓝 point) := by
  rw [nhds_point]
  exact le_top

/-- The neighbourhoods of a point of `X` in the closed extension are the images of its
neighbourhoods in `X`. -/
theorem nhds_some (x : X) : 𝓝 (x : ClosedExtension X) = map some (𝓝 x) :=
  (isOpenEmbedding_some.map_nhds_eq x).symm

/-- The new point lies in the closure of every nonempty set. -/
theorem point_mem_closure {s : Set (ClosedExtension X)} (hs : s.Nonempty) :
    point ∈ closure s :=
  mem_closure_iff.2 fun _ ho hp ↦ by rwa [eq_univ_of_isOpen_of_point_mem ho hp, univ_inter]

/-- The closure of the new point is the new point. -/
theorem closure_singleton_point : closure ({point} : Set (ClosedExtension X)) = {point} :=
  isClosed_singleton_point.closure_eq

/-- Every point specialises to the new point. -/
theorem specializes_point (z : ClosedExtension X) : z ⤳ point :=
  specializes_iff_mem_closure.2 (point_mem_closure (singleton_nonempty z))

/-- The new point specialises only to itself. -/
theorem point_specializes_iff {z : ClosedExtension X} : point ⤳ z ↔ z = point := by
  rw [specializes_iff_mem_closure, closure_singleton_point, mem_singleton_iff]

/-- Two points of `X` are related by specialisation in the closed extension exactly as in `X`. -/
theorem some_specializes_some_iff {x y : X} : (x : ClosedExtension X) ⤳ y ↔ x ⤳ y :=
  isEmbedding_some.isInducing.specializes_iff

/-- If `X` is nonempty, its points are dense in the closed extension. -/
theorem denseRange_some [Nonempty X] : DenseRange (some : X → ClosedExtension X) := by
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun z ↦ ?_)
  cases z with
  | point => exact point_mem_closure (range_nonempty _)
  | coe x => exact subset_closure (mem_range_self x)

/-- The closed extension of a nonempty space is not T₁: a point of `X` specialises to the new
point. -/
theorem not_t1Space [Nonempty X] : ¬T1Space (ClosedExtension X) := fun _ ↦
  some_ne_point (Classical.arbitrary X) (specializes_point _).eq

/-- The closed extension of any space is compact: the only open set containing the new point is
the whole space. -/
instance instCompactSpace : CompactSpace (ClosedExtension X) :=
  ⟨fun f hf _ ↦ ⟨point, mem_univ _, by rw [ClusterPt, nhds_point, top_inf_eq]; exact hf⟩⟩

/-- The closed extension of any space is ultraconnected: the new point lies in the closure of
every point. -/
instance instUltraconnectedSpace : UltraconnectedSpace (ClosedExtension X) :=
  ⟨fun x y ↦ ⟨point, point_mem_closure (singleton_nonempty x),
    point_mem_closure (singleton_nonempty y)⟩⟩

/-- The closed extension is T₀ if `X` is. -/
instance [T0Space X] : T0Space (ClosedExtension X) := by
  refine (t0Space_iff_inseparable _).2 fun a b h ↦ ?_
  cases a with
  | point => exact (point_specializes_iff.1 h.specializes).symm
  | coe x =>
    cases b with
    | point => exact point_specializes_iff.1 h.specializes'
    | coe y => exact congrArg some (isEmbedding_some.isInducing.inseparable_iff.1 h).eq

/-- The closed extension is T₀ if and only if `X` is. -/
theorem t0Space_iff : T0Space (ClosedExtension X) ↔ T0Space X :=
  ⟨fun _ ↦ isEmbedding_some.t0Space, fun _ ↦ inferInstance⟩

/-- The closed extension of an Alexandrov space is Alexandrov: an intersection of open sets is the
whole space if they all are, and otherwise misses the new point and has open trace on `X`. -/
instance [AlexandrovDiscrete X] : AlexandrovDiscrete (ClosedExtension X) where
  isOpen_sInter S hS := by
    refine ⟨?_, fun hp ↦ sInter_eq_univ.2 fun s hs ↦
      eq_univ_of_isOpen_of_point_mem (hS s hs) (hp s hs)⟩
    rw [preimage_sInter]
    exact isOpen_iInter₂ fun s hs ↦ (hS s hs).1

/-- The closed extension is Alexandrov if and only if `X` is. -/
theorem alexandrovDiscrete_iff : AlexandrovDiscrete (ClosedExtension X) ↔ AlexandrovDiscrete X :=
  ⟨fun _ ↦ isEmbedding_some.isInducing.alexandrovDiscrete, fun _ ↦ inferInstance⟩

end ClosedExtension

end TopologyByExample
