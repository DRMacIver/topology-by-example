/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.Constructions
public import Mathlib.Topology.Constructions.SumProd
import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Sequences
public import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RealUltrafilters
public import TopologyByExample.Theorems.ScottProductCore
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SigmaBasisProduct
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Operators.ConsolidatedPart01`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Operators.ClosedExtension
section _Consolidated_001

/-!
# The closed extension of a space

The *closed extension* of a topological space `X` is `X` with one new point `p` adjoined, whose
nonempty open sets are the sets `U ∪ {p}` with `U` open in `X`. Equivalently, a set is open if
its trace on `X` is open in `X` and it contains `p` as soon as it is nonempty.

The new point is open and dense, and `X` sits inside the closed extension as a closed subspace (the
complement of the new point). Since every point lies in the closure of the new point, the closed
extension of a nonempty space is never T₁, and in particular never Hausdorff.

The closed extension has many properties of `X` exactly: it is first countable, second countable,
Lindelöf, compact, σ-compact, countably compact, sequentially compact or weakly locally compact if
and only if `X` is. It is always separable, whatever `X` is, since the new point is dense.

## Main definitions

* `TopologyByExample.ClosedExtension X`: the closed extension of `X`, with its topology.
* `TopologyByExample.ClosedExtension.point`: the new point.
* `TopologyByExample.ClosedExtension.some`: the inclusion of `X`, also available as a coercion.

## Main statements

* `TopologyByExample.ClosedExtension.isClosedEmbedding_some`: `X` is a closed subspace.
* `TopologyByExample.ClosedExtension.isOpen_singleton_point`,
  `TopologyByExample.ClosedExtension.dense_singleton_point`: the new point is open and dense.
* `TopologyByExample.ClosedExtension.nhds_some`: the neighbourhoods of a point of `X` are the sets
  that contain the new point and whose trace on `X` is a neighbourhood of the point in `X`.
* `TopologyByExample.ClosedExtension.not_t2Space`: the closed extension of a nonempty space is not
  Hausdorff.
* `TopologyByExample.ClosedExtension.firstCountableTopology_iff`,
  `secondCountableTopology_iff`, `lindelofSpace_iff`, `compactSpace_iff`,
  `sigmaCompactSpace_iff`, `countablyCompactSpace_iff`, `seqCompactSpace_iff`,
  `weaklyLocallyCompactSpace_iff`: the properties that the closed extension shares with `X`.
* `TopologyByExample.ClosedExtension.instPreirreducibleSpace`,
  `TopologyByExample.ClosedExtension.ultraconnectedSpace_iff`,
  `TopologyByExample.ClosedExtension.scatteredSpace_iff`,
  `TopologyByExample.ClosedExtension.not_isMeagre_univ`: the closed extension is hyperconnected
  and of second category, and ultraconnected or scattered exactly when the space is.
* `TopologyByExample.ClosedExtension.instAlexandrovDiscrete`: the closed extension of an Alexandrov
  space is Alexandrov.
* `TopologyByExample.ClosedExtension.instFinite`, `instCountable`, `instInfinite`,
  `instUncountable`: the closed extension has one point more than `X`.

## Separation axioms

The closed extension is T₀ if and only if `X` is
(`TopologyByExample.ClosedExtension.t0Space_iff`). If `X` is nonempty it is not R₀
(`TopologyByExample.ClosedExtension.not_r0Space`), hence not T₁, regular, completely regular or
perfectly normal; and it is normal if and only if no two disjoint
closed sets of `X` are both nonempty (`TopologyByExample.ClosedExtension.normalSpace_iff`), so not
normal when `X` is a T₁ space with two points (`TopologyByExample.ClosedExtension.not_normalSpace`).

## Connectedness properties

The closed extension of any space is path connected and locally path connected (hence connected and
locally connected), because its new point lies in every nonempty open set
(`TopologyByExample.ClosedExtension.instPathPreconnectedSpace`,
`TopologyByExample.ClosedExtension.instLocallyPathConnectedSpace`). If `X` is nonempty, the closed
extension is not T₁, so not totally disconnected or totally separated, and it is not
zero-dimensional (`TopologyByExample.ClosedExtension.not_totallyDisconnectedSpace`, ...). The
closed extension of `X` is hereditarily connected if and only if `X` is
(`TopologyByExample.ClosedExtension.hereditarilyConnectedSpace_iff`): its open sets are `∅` and
the open sets of `X` with the new point added, and these form a chain when the open sets of `X` do.

## References

Steen and Seebach, *Counterexamples in Topology*, Example 12, item 20, where the construction
gets its name: `X` is a closed subspace of its closed extension, and the closed sets other than the
whole space are exactly the closed sets of `X`. The particular point topologies are the closed
extensions of discrete spaces. The *open extension* (Example 16, item 8;
`TopologyByExample.OpenExtension`) instead adjoins a point whose only open neighbourhood is the
whole space, so that `X` is an open subspace.

## Tags

closed extension, particular point, adjoining a point

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The closed extension of `X`: `X` with one new point adjoined, whose nonempty open sets are the
open sets of `X` with the new point added. The topology is the instance
`ClosedExtension.instTopologicalSpace`. -/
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

/-- The closed extension is the inclusion of `X` with the new point inserted. -/
theorem insert_point_range_some : insert point (range (some : X → ClosedExtension X)) = univ := by
  rw [range_some, insert_eq, union_compl_self]

/-- The preimage of a set with the new point inserted is the preimage of the set. -/
@[simp]
theorem preimage_some_insert_point (s : Set (ClosedExtension X)) :
    some ⁻¹' insert point s = some ⁻¹' s := by
  ext; simp

/-- The trace on `X` of the image of a set of `X` is the set. -/
@[simp]
theorem preimage_some_image_some (s : Set X) : some ⁻¹' (some '' s : Set (ClosedExtension X)) = s :=
  some_injective.preimage_image s

variable [TopologicalSpace X]

/-- The topology of the closed extension: a set is open if its trace on `X` is open and it contains
the new point whenever it is nonempty. -/
instance instTopologicalSpace : TopologicalSpace (ClosedExtension X) where
  IsOpen s := IsOpen (some ⁻¹' s) ∧ (s.Nonempty → point ∈ s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ mem_univ _⟩
  isOpen_inter s t hs ht :=
    ⟨hs.1.inter ht.1, fun ⟨_, hzs, hzt⟩ ↦ ⟨hs.2 ⟨_, hzs⟩, ht.2 ⟨_, hzt⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨z, s, hs, hz⟩ ↦ ⟨s, hs, (hS s hs).2 ⟨z, hz⟩⟩⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ (hS s hs).1

/-- A set is open if and only if its trace on `X` is open and, if it is nonempty, it contains the
new point. -/
theorem isOpen_iff {s : Set (ClosedExtension X)} :
    IsOpen s ↔ IsOpen (some ⁻¹' s) ∧ (s.Nonempty → point ∈ s) :=
  Iff.rfl

/-- A set containing the new point is open if and only if its trace on `X` is open. -/
theorem isOpen_iff_of_point_mem {s : Set (ClosedExtension X)} (hs : point ∈ s) :
    IsOpen s ↔ IsOpen (some ⁻¹' s) :=
  ⟨And.left, fun h ↦ ⟨h, fun _ ↦ hs⟩⟩

/-- A nonempty open set contains the new point. -/
theorem point_mem_of_isOpen {s : Set (ClosedExtension X)} (hs : IsOpen s) (hne : s.Nonempty) :
    point ∈ s :=
  hs.2 hne

/-- An open set of `X` with the new point added is open. -/
theorem isOpen_insert_point_image {U : Set X} (hU : IsOpen U) :
    IsOpen (insert point (some '' U)) :=
  (isOpen_iff_of_point_mem (mem_insert _ _)).2 (by simpa using hU)

/-- The new point is open. -/
theorem isOpen_singleton_point : IsOpen ({point} : Set (ClosedExtension X)) := by
  simpa using isOpen_insert_point_image (X := X) isOpen_empty

/-- The neighbourhoods of the new point are the sets containing it. -/
theorem nhds_point : 𝓝 (point : ClosedExtension X) = pure point :=
  (isOpen_singleton_iff_nhds_eq_pure _).1 isOpen_singleton_point

/-- The inclusion of `X` in its closed extension is continuous. -/
theorem continuous_some : Continuous (some : X → ClosedExtension X) :=
  ⟨fun _ hs ↦ hs.1⟩

/-- `X` is a subspace of its closed extension. -/
theorem isEmbedding_some : IsEmbedding (some : X → ClosedExtension X) := by
  refine ⟨⟨?_⟩, some_injective⟩
  ext U
  refine ⟨fun hU ↦ ⟨_, isOpen_insert_point_image hU, by simp⟩, ?_⟩
  rintro ⟨s, hs, rfl⟩
  exact hs.1

/-- The points of `X` form a closed set. -/
theorem isClosed_range_some : IsClosed (range (some : X → ClosedExtension X)) := by
  rw [range_some, isClosed_compl_iff]
  exact isOpen_singleton_point

/-- `X` is a closed subspace of its closed extension. -/
theorem isClosedEmbedding_some : IsClosedEmbedding (some : X → ClosedExtension X) :=
  ⟨isEmbedding_some, isClosed_range_some⟩

/-- Every nonempty open set contains the new point. -/
theorem dense_singleton_point : Dense ({point} : Set (ClosedExtension X)) :=
  dense_iff_inter_open.2 fun _ hU hne ↦ ⟨point, point_mem_of_isOpen hU hne, rfl⟩

/-- Every point lies in the closure of the new point. -/
theorem closure_singleton_point : closure ({point} : Set (ClosedExtension X)) = univ :=
  dense_singleton_point.closure_eq

/-- The new point specializes to every point. -/
theorem point_specializes (z : ClosedExtension X) : (point : ClosedExtension X) ⤳ z :=
  specializes_iff_mem_closure.2 ((closure_singleton_point (X := X)).symm ▸ mem_univ z)

/-- A set is a neighbourhood of a point of `X` in the closed extension if and only if it contains
the new point and its trace on `X` is a neighbourhood of the point. -/
theorem mem_nhds_some {x : X} {s : Set (ClosedExtension X)} :
    s ∈ 𝓝 (x : ClosedExtension X) ↔ some ⁻¹' s ∈ 𝓝 x ∧ point ∈ s := by
  refine ⟨fun hs ↦ ⟨continuous_some.continuousAt hs, ?_⟩, fun ⟨hs, hp⟩ ↦ ?_⟩
  · obtain ⟨t, hts, ht, hxt⟩ := mem_nhds_iff.1 hs
    exact hts (point_mem_of_isOpen ht ⟨_, hxt⟩)
  · obtain ⟨U, hUs, hU, hxU⟩ := mem_nhds_iff.1 hs
    refine mem_nhds_iff.2 ⟨_, ?_, isOpen_insert_point_image hU, mem_insert_of_mem _ ⟨x, hxU, rfl⟩⟩
    exact insert_subset hp (image_subset_iff.2 hUs)

/-- The neighbourhood filter of a point of `X` in its closed extension. -/
theorem nhds_some (x : X) : 𝓝 (x : ClosedExtension X) = map some (𝓝 x) ⊔ pure point := by
  ext s
  rw [mem_nhds_some, mem_sup, mem_map, mem_pure]

/-- The closed extension of a nonempty space is not T₁. -/
theorem not_t1Space [Nonempty X] : ¬T1Space (ClosedExtension X) := fun _ ↦
  point_ne_some (Classical.arbitrary X) (point_specializes (X := X) _).eq

/-- The closed extension of a nonempty space is not Hausdorff. -/
theorem not_t2Space [Nonempty X] : ¬T2Space (ClosedExtension X) := fun _ ↦
  not_t1Space (X := X) inferInstance

/-! ### Properties shared with `X` -/

/-- The closed extension of any space is separable: the new point is dense. -/
instance : SeparableSpace (ClosedExtension X) :=
  ⟨⟨{point}, countable_singleton _, dense_singleton_point⟩⟩

/-- The closed extension of a first countable space is first countable. -/
instance [FirstCountableTopology X] : FirstCountableTopology (ClosedExtension X) where
  nhds_generated_countable
    | .point => by rw [nhds_point]; infer_instance
    | (x : X) => by rw [nhds_some]; infer_instance

/-- The closed extension of `X` is first countable if and only if `X` is. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (ClosedExtension X) ↔ FirstCountableTopology X :=
  ⟨fun _ ↦ isEmbedding_some.firstCountableTopology, fun _ ↦ inferInstance⟩

/-- The closed extension of a second countable space is second countable. -/
instance [SecondCountableTopology X] : SecondCountableTopology (ClosedExtension X) := by
  refine IsTopologicalBasis.secondCountableTopology
    (b := insert {point} ((fun U ↦ insert point (some '' U)) '' countableBasis X)) ?_
    (((countable_countableBasis X).image _).insert _)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun z u hzu hu ↦ ?_
  · rintro _ (rfl | ⟨U, hU, rfl⟩)
    exacts [isOpen_singleton_point, isOpen_insert_point_image (isOpen_of_mem_countableBasis hU)]
  · cases z with
    | point => exact ⟨{point}, mem_insert _ _, rfl, singleton_subset_iff.2 hzu⟩
    | coe x =>
      obtain ⟨U, hU, hxU, hUu⟩ :=
        (isBasis_countableBasis X).exists_subset_of_mem_open (mem_preimage.2 hzu) hu.1
      exact ⟨_, mem_insert_of_mem _ ⟨U, hU, rfl⟩, mem_insert_of_mem _ ⟨x, hxU, rfl⟩,
        insert_subset (point_mem_of_isOpen hu ⟨_, hzu⟩) (image_subset_iff.2 hUu)⟩

/-- The closed extension of `X` is second countable if and only if `X` is. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (ClosedExtension X) ↔ SecondCountableTopology X :=
  ⟨fun _ ↦ isEmbedding_some.isInducing.secondCountableTopology, fun _ ↦ inferInstance⟩

/-- The closed extension of a Lindelöf space is Lindelöf. -/
instance [LindelofSpace X] : LindelofSpace (ClosedExtension X) := by
  rw [← isLindelof_univ_iff, ← insert_point_range_some]
  exact (isLindelof_range continuous_some).insert _

/-- The closed extension of `X` is Lindelöf if and only if `X` is. -/
theorem lindelofSpace_iff : LindelofSpace (ClosedExtension X) ↔ LindelofSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.LindelofSpace, fun _ ↦ inferInstance⟩

/-- The closed extension of a compact space is compact. -/
instance [CompactSpace X] : CompactSpace (ClosedExtension X) := by
  rw [← isCompact_univ_iff, ← insert_point_range_some]
  exact (isCompact_range continuous_some).insert _

/-- The closed extension of `X` is compact if and only if `X` is. -/
theorem compactSpace_iff : CompactSpace (ClosedExtension X) ↔ CompactSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.compactSpace, fun _ ↦ inferInstance⟩

/-- The closed extension of a σ-compact space is σ-compact. -/
instance [SigmaCompactSpace X] : SigmaCompactSpace (ClosedExtension X) := by
  refine ⟨⟨fun n ↦ insert point (some '' compactCovering X n),
    fun n ↦ ((isCompact_compactCovering X n).image continuous_some).insert _, ?_⟩⟩
  refine eq_univ_of_forall fun z ↦ ?_
  cases z with
  | point => exact mem_iUnion.2 ⟨0, mem_insert _ _⟩
  | coe x =>
    obtain ⟨n, hn⟩ := mem_iUnion.1 (iUnion_compactCovering X ▸ mem_univ x)
    exact mem_iUnion.2 ⟨n, mem_insert_of_mem _ ⟨x, hn, rfl⟩⟩

/-- The closed extension of `X` is σ-compact if and only if `X` is. -/
theorem sigmaCompactSpace_iff : SigmaCompactSpace (ClosedExtension X) ↔ SigmaCompactSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.sigmaCompactSpace, fun _ ↦ inferInstance⟩

/-- The closed extension of a countably compact space is countably compact. -/
instance [CountablyCompactSpace X] : CountablyCompactSpace (ClosedExtension X) := by
  rw [← isCountablyCompact_univ_iff, ← insert_point_range_some, insert_eq, ← image_univ]
  exact isCountablyCompact_singleton.union
    ((isCountablyCompact_univ_iff.2 ‹_›).image continuous_some)

/-- The closed extension of `X` is countably compact if and only if `X` is. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (ClosedExtension X) ↔ CountablyCompactSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.countablyCompactSpace, fun _ ↦ inferInstance⟩

/-- The closed extension of a sequentially compact space is sequentially compact. -/
instance [SeqCompactSpace X] : SeqCompactSpace (ClosedExtension X) := by
  rw [← isSeqCompact_univ_iff, ← insert_point_range_some, insert_eq, ← image_univ]
  exact isSeqCompact_singleton.union
    ((isSeqCompact_univ_iff.2 ‹_›).image continuous_some.seqContinuous)

/-- The closed extension of `X` is sequentially compact if and only if `X` is. -/
theorem seqCompactSpace_iff : SeqCompactSpace (ClosedExtension X) ↔ SeqCompactSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.seqCompactSpace, fun _ ↦ inferInstance⟩

/-- The closed extension of a weakly locally compact space is weakly locally compact. -/
instance [WeaklyLocallyCompactSpace X] : WeaklyLocallyCompactSpace (ClosedExtension X) where
  exists_compact_mem_nhds
    | .point => ⟨{point}, isCompact_singleton, isOpen_singleton_point.mem_nhds rfl⟩
    | (x : X) => by
      obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
      refine ⟨insert point (some '' K), (hK.image continuous_some).insert _,
        mem_nhds_some.2 ⟨?_, mem_insert _ _⟩⟩
      simpa using hKx

/-- The closed extension of `X` is weakly locally compact if and only if `X` is. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (ClosedExtension X) ↔ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.weaklyLocallyCompactSpace, fun _ ↦ inferInstance⟩

end ClosedExtension

/-! ### Separation axioms -/

namespace ClosedExtension

variable {X : Type*} [TopologicalSpace X]

/-- A point of `X` does not specialize to the new point of the closed extension, which is open. -/
theorem not_some_specializes_point (x : X) : ¬(x : ClosedExtension X) ⤳ point := fun h ↦
  some_ne_point x (h.mem_open isOpen_singleton_point rfl)

/-- The closed extension is T₀ if `X` is. -/
instance [T0Space X] : T0Space (ClosedExtension X) := by
  refine (t0Space_iff_inseparable _).2 fun a b h ↦ ?_
  cases a with
  | point =>
    cases b with
    | point => rfl
    | coe y => exact absurd h.specializes' (not_some_specializes_point y)
  | coe x =>
    cases b with
    | point => exact absurd h.specializes (not_some_specializes_point x)
    | coe y => exact congrArg some (isEmbedding_some.isInducing.inseparable_iff.1 h).eq

/-- The closed extension is T₀ if and only if `X` is. -/
theorem t0Space_iff : T0Space (ClosedExtension X) ↔ T0Space X :=
  ⟨fun _ ↦ isEmbedding_some.t0Space, fun _ ↦ inferInstance⟩

/-- The closed extension of a nonempty space is not R₀: the new point specializes to every point,
but no point of `X` specializes to the new point. -/
theorem not_r0Space [Nonempty X] : ¬R0Space (ClosedExtension X) := fun _ ↦
  not_some_specializes_point (Classical.arbitrary X) (point_specializes _).symm

/-- The closed extension of a nonempty space is not regular. -/
theorem not_regularSpace [Nonempty X] : ¬RegularSpace (ClosedExtension X) := fun _ ↦
  not_r0Space (X := X) inferInstance

/-- The closed extension of a nonempty space is not perfectly normal. -/
theorem not_perfectlyNormalSpace [Nonempty X] : ¬PerfectlyNormalSpace (ClosedExtension X) :=
  fun _ ↦ not_r0Space (X := X) inferInstance

/-- A closed set of the closed extension that contains the new point is everything. -/
theorem eq_univ_of_isClosed_of_point_mem {s : Set (ClosedExtension X)} (hs : IsClosed s)
    (h : point ∈ s) : s = univ := by
  have : closure ({point} : Set (ClosedExtension X)) ⊆ s :=
    closure_minimal (singleton_subset_iff.2 h) hs
  rwa [closure_singleton_point, univ_subset_iff] at this

/-- The closed extension of `X` is normal if and only if no two disjoint closed sets of `X` are
both nonempty: two nonempty open sets of the closed extension always meet at the new point. -/
theorem normalSpace_iff : NormalSpace (ClosedExtension X) ↔
    ∀ s t : Set X, IsClosed s → IsClosed t → Disjoint s t → s = ∅ ∨ t = ∅ := by
  constructor
  · intro _ s t hs ht hst
    by_contra! h
    obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
      normal_separation (isClosedEmbedding_some.isClosedMap s hs)
        (isClosedEmbedding_some.isClosedMap t ht)
        ((disjoint_image_iff some_injective).2 hst)
    have hpU := point_mem_of_isOpen hU ((h.1.image some).mono hsU)
    have hpV := point_mem_of_isOpen hV ((h.2.image some).mono htV)
    exact hUV.ne_of_mem hpU hpV rfl
  · intro h
    refine ⟨fun s t hs ht hst ↦ ?_⟩
    by_cases hps : point ∈ s
    · rw [eq_univ_of_isClosed_of_point_mem hs hps, univ_disjoint] at hst
      rw [hst]
      exact SeparatedNhds.empty_right _
    by_cases hpt : point ∈ t
    · rw [eq_univ_of_isClosed_of_point_mem ht hpt, disjoint_univ] at hst
      rw [hst]
      exact SeparatedNhds.empty_left _
    have hsub {u : Set (ClosedExtension X)} (hu : point ∉ u) : u = some '' (some ⁻¹' u) := by
      rw [image_preimage_eq_inter_range, range_some, inter_eq_left.2]
      exact fun z hz hzp ↦ hu (mem_singleton_iff.1 hzp ▸ hz)
    rcases h _ _ (hs.preimage continuous_some) (ht.preimage continuous_some)
      (hst.preimage some) with h' | h'
    · rw [hsub hps, h', image_empty]
      exact SeparatedNhds.empty_left _
    · rw [hsub hpt, h', image_empty]
      exact SeparatedNhds.empty_right _

/-- The closed extension of a T₁ space with two distinct points is not normal. -/
theorem not_normalSpace [T1Space X] [Nontrivial X] : ¬NormalSpace (ClosedExtension X) := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  intro h
  rcases normalSpace_iff.1 h {x} {y} isClosed_singleton isClosed_singleton
    (disjoint_singleton.2 hxy) with h' | h' <;> exact (singleton_nonempty _).ne_empty h'

end ClosedExtension

/-! ### Connectedness properties -/

namespace ClosedExtension

variable {X : Type*} [TopologicalSpace X]

/-- The closed extension of any space is path preconnected: the new point specializes to every
point, so it is joined to every point by a path. -/
instance instPathPreconnectedSpace : PathPreconnectedSpace (ClosedExtension X) :=
  pathPreconnectedSpace_of_forall_specializes point point_specializes

/-- The closed extension of any space is locally path connected: every neighbourhood of a point
contains the new point, so it is path connected. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace (ClosedExtension X) :=
  locallyPathConnectedSpace_of_forall_specializes point point_specializes

/-- The closed extension of a nonempty space is not totally disconnected: it is not T₁. -/
theorem not_totallyDisconnectedSpace [Nonempty X] :
    ¬TotallyDisconnectedSpace (ClosedExtension X) :=
  fun _ ↦ not_t1Space (X := X) inferInstance

/-- The closed extension of a nonempty space is not totally separated. -/
theorem not_totallySeparatedSpace [Nonempty X] : ¬TotallySeparatedSpace (ClosedExtension X) :=
  fun _ ↦ not_totallyDisconnectedSpace (X := X) inferInstance

/-- The closed extension of a nonempty space is not zero-dimensional: being connected, it would be
indiscrete, but the new point is a nonempty open set other than the whole space. -/
theorem not_zeroDimensionalSpace [Nonempty X] : ¬ZeroDimensionalSpace (ClosedExtension X) :=
  fun _ ↦ by
    have := indiscreteTopology_of_preconnectedSpace (X := ClosedExtension X)
    rcases (IndiscreteTopology.isOpen_iff _).1 (isOpen_singleton_point (X := X)) with h | h
    · exact (singleton_nonempty _).ne_empty h
    · exact some_ne_point (Classical.arbitrary X) (h ▸ mem_univ _ : _ ∈ ({point} : Set _))

end ClosedExtension

end TopologyByExample

/-! ### Complete metrizability and second category -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace ClosedExtension

/-- The new point of the closed extension is isolated. -/
instance hasIsolatedPoint : HasIsolatedPoint (ClosedExtension X) :=
  ⟨⟨point, isOpen_singleton_point⟩⟩

/-- The closed extension of any space is of second category in itself: its new point is
isolated. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set (ClosedExtension X)) :=
  not_isMeagre_univ_of_hasIsolatedPoint

end ClosedExtension

end TopologyByExample

/-! ### Hyperconnectedness, ultraconnectedness and strong connectedness -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### The closed extension -/

namespace ClosedExtension

/-- The closed extension of any space is hyperconnected: every nonempty open set contains the new
point. -/
instance instPreirreducibleSpace : PreirreducibleSpace (ClosedExtension X) :=
  .of_forall_nonempty_inter fun _ _ hU hV hUne hVne ↦
    ⟨point, point_mem_of_isOpen hU hUne, point_mem_of_isOpen hV hVne⟩

/-- The closed extension of `X` is ultraconnected if and only if `X` is. A point of `X` specialises
in the closed extension only to points of `X`, exactly as in `X`; the new point specialises to every
point. -/
theorem ultraconnectedSpace_iff :
    UltraconnectedSpace (ClosedExtension X) ↔ UltraconnectedSpace X := by
  refine ⟨fun _ ↦ ultraconnectedSpace_iff_exists_specializes.2 fun x y ↦ ?_,
    fun _ ↦ ultraconnectedSpace_iff_exists_specializes.2 fun z w ↦ ?_⟩
  · obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes (x : ClosedExtension X) y
    cases z with
    | point => exact (not_some_specializes_point x hx).elim
    | coe z =>
      exact ⟨z, isEmbedding_some.isInducing.specializes_iff.1 hx,
        isEmbedding_some.isInducing.specializes_iff.1 hy⟩
  · cases z with
    | point => exact ⟨w, point_specializes w, specializes_rfl⟩
    | coe x =>
      cases w with
      | point => exact ⟨x, specializes_rfl, point_specializes _⟩
      | coe y =>
        obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes x y
        exact ⟨z, hx.map continuous_some, hy.map continuous_some⟩

end ClosedExtension

end TopologyByExample

/-! ### Discreteness, scatteredness, extremal disconnectedness and total path disconnectedness -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace ClosedExtension

/-- The closed extension of a scattered space is scattered: the new point is isolated, and a set
missing it lies in the subspace `X`. -/
instance [ScatteredSpace X] : ScatteredSpace (ClosedExtension X) := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases hp : point ∈ s
  · exact ⟨_, hp, {point}, isOpen_singleton_point.mem_nhds rfl, inter_subset_left⟩
  · refine ScatteredSpace.exists_isolated_of_isEmbedding isEmbedding_some (fun z hz ↦ ?_) hs
    rw [range_some]
    rintro rfl
    exact hp hz

/-- The closed extension of `X` is scattered if and only if `X` is. -/
theorem scatteredSpace_iff : ScatteredSpace (ClosedExtension X) ↔ ScatteredSpace X :=
  ⟨fun _ ↦ ScatteredSpace.of_injective some_injective continuous_some, fun _ ↦ inferInstance⟩

end ClosedExtension

end TopologyByExample

/-! ### Counting the points, and Alexandrov spaces -/

namespace TopologyByExample

open Set

namespace ClosedExtension

/-! ### Counting the points -/

section Counting

variable {X : Type*}

/-- The closed extension of a finite set is finite. -/
instance instFinite [Finite X] : Finite (ClosedExtension X) :=
  inferInstanceAs (Finite (Option X))

/-- The closed extension of a countable set is countable. -/
instance instCountable [Countable X] : Countable (ClosedExtension X) :=
  inferInstanceAs (Countable (Option X))

/-- The closed extension of an infinite set is infinite. -/
instance instInfinite [Infinite X] : Infinite (ClosedExtension X) :=
  inferInstanceAs (Infinite (Option X))

/-- The closed extension of an uncountable set is uncountable. -/
instance instUncountable [Uncountable X] : Uncountable (ClosedExtension X) :=
  inferInstanceAs (Uncountable (Option X))

end Counting

section Alexandrov

variable {X : Type*} [TopologicalSpace X]

/-! ### Alexandrov spaces -/

/-- The closed extension of an Alexandrov space is Alexandrov: an intersection of open sets has an
open trace on `X`, and if it is nonempty, each of the sets is nonempty and so contains the new
point. -/
instance instAlexandrovDiscrete [AlexandrovDiscrete X] :
    AlexandrovDiscrete (ClosedExtension X) where
  isOpen_sInter S hS := by
    refine ⟨?_, fun ⟨z, hz⟩ s hs ↦ point_mem_of_isOpen (hS s hs) ⟨z, hz s hs⟩⟩
    rw [preimage_sInter]
    exact isOpen_iInter₂ fun s hs ↦ (hS s hs).1

end Alexandrov

end ClosedExtension

end TopologyByExample

/-! ### Hereditary connectedness -/

namespace TopologyByExample

namespace ClosedExtension

variable {X : Type*} [TopologicalSpace X]

/-- The closed extension of a hereditarily connected space is hereditarily connected: its open
sets are `∅` and the open sets of `X` with the new point added, and these form a chain when the open
sets of `X` do. -/
instance instHereditarilyConnectedSpace [HereditarilyConnectedSpace X] :
    HereditarilyConnectedSpace (ClosedExtension X) := by
  rw [hereditarilyConnectedSpace_iff_isChain_isOpen]
  have hX := (hereditarilyConnectedSpace_iff_isChain_isOpen (X := X)).1 inferInstance
  have key : ∀ u v : Set (ClosedExtension X), IsOpen u → IsOpen v → v.Nonempty →
      some ⁻¹' u ⊆ some ⁻¹' v → u ⊆ v := by
    intro u v _ hv hvne huv z hz
    cases z with
    | point => exact point_mem_of_isOpen hv hvne
    | coe x => exact huv hz
  intro u hu v hv _
  rcases v.eq_empty_or_nonempty with rfl | hvne
  · exact Or.inr (empty_subset _)
  rcases u.eq_empty_or_nonempty with rfl | hune
  · exact Or.inl (empty_subset _)
  by_cases htr : some ⁻¹' u = some ⁻¹' v
  · exact Or.inl (key u v hu hv hvne htr.le)
  rcases hX (isOpen_iff.1 hu).1 (isOpen_iff.1 hv).1 htr with h | h
  · exact Or.inl (key u v hu hv hvne h)
  · exact Or.inr (key v u hv hu hune h)

/-- The closed extension of `X` is hereditarily connected if and only if `X` is: `X` is a subspace
of its closed extension, and conversely the open sets of the extension form a chain when those of
`X` do. -/
theorem hereditarilyConnectedSpace_iff :
    HereditarilyConnectedSpace (ClosedExtension X) ↔ HereditarilyConnectedSpace X :=
  ⟨fun _ ↦ ⟨fun s ↦ isEmbedding_some.isInducing.isPreconnected_image.1
    (HereditarilyConnectedSpace.isPreconnected (some '' s))⟩, fun _ ↦ inferInstance⟩

end ClosedExtension

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Operators.CocountableRefinement
section _Consolidated_002

/-!
# The cocountable refinement of a topological space

Given a topological space `X`, the *cocountable refinement* `CocountableRefinement X` has the same
underlying set as `X` and the topology generated by sets of the form `U \ C` where `U` is open in
`X` and `C ⊆ X` is countable.

When `X` is a Baire, `T₁`, connected, nontrivial space, every nonempty open subset of `X` is
uncountable. Consequently:
* `CocountableRefinement X` preserves connectedness, submetrizability, and dispersion points;
* every countable subset is closed, so `CocountableRefinement X` is sequentially discrete (hence
  has no nontrivial convergent sequences) and fails countable tightness (hence is not sequential,
  not Fréchet–Urysohn, not first countable, and has no `σ`-locally finite base);
* if `X` is also separable, `CocountableRefinement X` fails semiregularity (hence is not regular,
  completely regular, normal, completely normal, perfectly normal, metrizable, paracompact, or
  hereditarily paracompact) and fails countable metacompactness (hence is not countably paracompact
  and not metacompact).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- The cocountable refinement of a topological space `X`, whose basic open sets are `U \ C` for
`U` open in `X` and `C ⊆ X` countable. -/
structure CocountableRefinement (X : Type*) where
  /-- The underlying point of `X`. -/
  val : X

namespace CocountableRefinement

variable {X : Type*}

/-- Forget the refined topology, mapping `CocountableRefinement X` to `X`. -/
def toOrig (x : CocountableRefinement X) : X := x.val

/-- View a point of `X` as a point of `CocountableRefinement X`. -/
def ofOrig (x : X) : CocountableRefinement X := ⟨x⟩

@[simp] theorem toOrig_ofOrig (x : X) : toOrig (ofOrig x) = x := rfl
@[simp] theorem ofOrig_toOrig (x : CocountableRefinement X) : ofOrig (toOrig x) = x := rfl

theorem toOrig_injective : Function.Injective (toOrig (X := X)) := fun a b h ↦ by
  cases a; cases b; cases h; rfl

theorem toOrig_surjective : Function.Surjective (toOrig (X := X)) := fun x ↦ ⟨ofOrig x, rfl⟩

variable [TopologicalSpace X]

/-- The cocountable refinement topology on `CocountableRefinement X`. -/
instance instTopologicalSpace : TopologicalSpace (CocountableRefinement X) where
  IsOpen W := ∀ x ∈ W, ∃ U : Set X, IsOpen U ∧ ∃ C : Set X, C.Countable ∧
    x.val ∈ U \ C ∧ ∀ y : CocountableRefinement X, y.val ∈ U \ C → y ∈ W
  isOpen_univ := fun _ _ ↦
    ⟨univ, isOpen_univ, ∅, countable_empty, ⟨mem_univ _, id⟩, fun _ _ ↦ mem_univ _⟩
  isOpen_inter W₁ W₂ h₁ h₂ := by
    rintro x ⟨hx1, hx2⟩
    obtain ⟨U₁, hU₁, C₁, hC₁, hxU₁, hsub₁⟩ := h₁ x hx1
    obtain ⟨U₂, hU₂, C₂, hC₂, hxU₂, hsub₂⟩ := h₂ x hx2
    refine ⟨U₁ ∩ U₂, hU₁.inter hU₂, C₁ ∪ C₂, hC₁.union hC₂,
      ⟨⟨hxU₁.1, hxU₂.1⟩, fun h ↦ h.elim hxU₁.2 hxU₂.2⟩, fun y hy ↦ ?_⟩
    exact ⟨hsub₁ y ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
      hsub₂ y ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨W, hWS, hxW⟩ := mem_sUnion.mp hx
    obtain ⟨U, hU, C, hC, hxUC, hsub⟩ := hS W hWS x hxW
    exact ⟨U, hU, C, hC, hxUC, fun y hy ↦ mem_sUnion.mpr ⟨W, hWS, hsub y hy⟩⟩

/-- Characterization of open sets in `CocountableRefinement X`. -/
theorem isOpen_iff {W : Set (CocountableRefinement X)} :
    IsOpen W ↔ ∀ x ∈ W, ∃ U : Set X, IsOpen U ∧ ∃ C : Set X, C.Countable ∧
      x.val ∈ U \ C ∧ ∀ y : CocountableRefinement X, y.val ∈ U \ C → y ∈ W := Iff.rfl

/-- The identity map to the original topology is continuous. -/
theorem continuous_toOrig : Continuous (toOrig (X := X)) := by
  rw [continuous_def]
  intro U hU x hx
  exact ⟨U, hU, ∅, countable_empty, ⟨hx, id⟩, fun _ hy ↦ hy.1⟩

/-- Every set of the form `U \ C` (`U` open in `X`, `C` countable) is open in the refinement. -/
theorem isOpen_sdiff_countable {U C : Set X} (hU : IsOpen U) (hC : C.Countable) :
    IsOpen {x : CocountableRefinement X | x.val ∈ U \ C} :=
  fun _ hx ↦ ⟨U, hU, C, hC, hx, fun _ hy ↦ hy⟩

/-- Every countable subset of `CocountableRefinement X` is closed. -/
theorem isClosed_of_countable {S : Set (CocountableRefinement X)} (hS : S.Countable) :
    IsClosed S := by
  rw [← isOpen_compl_iff]
  have heq : Sᶜ = {x : CocountableRefinement X | x.val ∈ univ \ (toOrig '' S)} := by
    ext x
    simp only [mem_compl_iff, mem_ofPred_eq, Set.mem_sdiff, mem_univ, true_and, mem_image]
    constructor
    · rintro hx ⟨y, hyS, hyx⟩
      exact hx (toOrig_injective hyx ▸ hyS)
    · intro h hxS
      exact h ⟨x, hxS, rfl⟩
  rw [heq]
  exact isOpen_sdiff_countable isOpen_univ (hS.image toOrig)

/-- Submetrizability is preserved by the cocountable refinement. -/
theorem submetrizableSpace [h : SubmetrizableSpace X] :
    SubmetrizableSpace (CocountableRefinement X) := by
  rename_i τ
  obtain ⟨t, hle, hmet⟩ := h.exists_metrizable_le
  refine @SubmetrizableSpace.mk (CocountableRefinement X) (@instTopologicalSpace X τ)
    ⟨TopologicalSpace.induced toOrig t, ?_, ?_⟩
  · intro W hW
    rcases hW with ⟨U, hUo, rfl⟩
    exact @Continuous.isOpen_preimage (CocountableRefinement X) X
      (@instTopologicalSpace X τ) τ toOrig (@continuous_toOrig X τ) U (hle U hUo)
  · have hind : @Topology.IsInducing (CocountableRefinement X) X
        (TopologicalSpace.induced toOrig t) t toOrig :=
      @Topology.IsInducing.induced (CocountableRefinement X) X t toOrig
    have hemb : @Topology.IsEmbedding (CocountableRefinement X) X
        (TopologicalSpace.induced toOrig t) t toOrig :=
      @Topology.IsEmbedding.mk (CocountableRefinement X) X
        (TopologicalSpace.induced toOrig t) t toOrig hind toOrig_injective
    exact @Topology.IsEmbedding.metrizableSpace (CocountableRefinement X) X
      (TopologicalSpace.induced toOrig t) t hmet toOrig hemb

/-- `CocountableRefinement X` is sequentially discrete (every convergent sequence is eventually
constant). -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (CocountableRefinement X) := by
  refine ⟨fun u x hlim ↦ ?_⟩
  let S : Set (CocountableRefinement X) := {y | y ≠ x ∧ ∃ n : ℕ, u n = y}
  have hScnt : S.Countable := (countable_range u).mono fun y hy ↦ hy.2
  have hScl : IsClosed S := isClosed_of_countable hScnt
  have hxS : x ∈ Sᶜ := fun hx ↦ hx.1 rfl
  have hev : ∀ᶠ n in atTop, u n ∈ Sᶜ := hlim.eventually (hScl.isOpen_compl.mem_nhds hxS)
  filter_upwards [hev] with n hn
  by_contra hne
  exact hn ⟨hne, n, rfl⟩

/-- `CocountableRefinement X` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence :
    ¬HasNontrivialConvergentSequence (CocountableRefinement X) := by
  rintro ⟨u, x, hinj, hlim⟩
  have hev := sequentiallyDiscreteSpace.eventually_eq_of_tendsto u x hlim
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  have h := hinj ((hN N le_rfl).trans (hN (N + 1) (by omega)).symm)
  omega

/-- If `X` is a Baire `T₁` preconnected nontrivial space, every nonempty open subset of `X` is
uncountable. -/
private theorem not_countable_of_isOpen_nonempty [BaireSpace X] [T1Space X]
    [PreconnectedSpace X] [Nontrivial X] {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty) :
    ¬U.Countable := by
  intro hUcnt
  obtain ⟨f, hf⟩ := hUcnt.exists_eq_range hUne
  have hdense : ∀ n : ℕ, Dense ({f n}ᶜ : Set X) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro V hVo ⟨y, hyV⟩
    by_cases hy : y = f n
    · subst hy
      by_contra hemp
      have hVsub : V ⊆ {f n} := fun z hz ↦ by
        by_contra hne
        exact hemp ⟨z, hz, hne⟩
      have hVeq : V = {f n} := subset_antisymm hVsub (singleton_subset_iff.mpr hyV)
      have hclopen : IsClopen ({f n} : Set X) := ⟨isClosed_singleton, hVeq ▸ hVo⟩
      have huniv : ({f n} : Set X) = univ := hclopen.eq_univ (singleton_nonempty _)
      obtain ⟨a, b, hab⟩ := exists_pair_ne X
      have ha : a = f n := mem_singleton_iff.mp (huniv.symm ▸ mem_univ a)
      have hb : b = f n := mem_singleton_iff.mp (huniv.symm ▸ mem_univ b)
      exact hab (ha.trans hb.symm)
    · exact ⟨y, hyV, hy⟩
  have hinter : Dense (⋂ n : ℕ, ({f n}ᶜ : Set X)) :=
    dense_iInter_of_isOpen (fun n ↦ isClosed_singleton.isOpen_compl) hdense
  have heq : (⋂ n : ℕ, ({f n}ᶜ : Set X)) = Uᶜ := by
    rw [hf]
    ext x
    simp [eq_comm]
  rw [heq] at hinter
  obtain ⟨y, hyU, hyUc⟩ := dense_iff_inter_open.mp hinter U hUo hUne
  exact hyUc hyU

/-- For every open set `W` in `CocountableRefinement X`, its closure coincides with the closure
of `toOrig '' W` in `X`. -/
theorem closure_image_eq_of_isOpen [BaireSpace X] [T1Space X] [PreconnectedSpace X] [Nontrivial X]
    {W : Set (CocountableRefinement X)} (hWo : IsOpen W) :
    toOrig '' closure W = closure (toOrig '' W) := by
  refine subset_antisymm (image_closure_subset_closure_image continuous_toOrig) ?_
  intro x hx
  refine ⟨ofOrig x, ?_, rfl⟩
  rw [mem_closure_iff]
  intro V hVo hxV
  obtain ⟨U, hUo, C, hCc, ⟨hxU, _⟩, hUsub⟩ := isOpen_iff.mp hVo (ofOrig x) hxV
  obtain ⟨y₀, hy₀U, ⟨y, hyW, rfl⟩⟩ := mem_closure_iff.mp hx U hUo hxU
  obtain ⟨U', hU'o, C', hC'c, ⟨hyU', _⟩, hU'sub⟩ := isOpen_iff.mp hWo y hyW
  have hunc : ¬(U ∩ U').Countable :=
    not_countable_of_isOpen_nonempty (hUo.inter hU'o) ⟨y.val, hy₀U, hyU'⟩
  have hne : ((U ∩ U') \ (C ∪ C')).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    exact hunc ((hCc.union hC'c).mono hemp)
  obtain ⟨z, ⟨hzU, hzU'⟩, hzC⟩ := hne
  exact ⟨ofOrig z, hUsub (ofOrig z) ⟨hzU, fun h ↦ hzC (Or.inl h)⟩,
    hU'sub (ofOrig z) ⟨hzU', fun h ↦ hzC (Or.inr h)⟩⟩

/-- Connectedness is preserved by the cocountable refinement of a Baire `T₁` nontrivial space. -/
theorem preconnectedSpace [BaireSpace X] [T1Space X] [PreconnectedSpace X] [Nontrivial X] :
    PreconnectedSpace (CocountableRefinement X) := by
  refine ⟨?_⟩
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ]
  intro s t hs ht huniv hdisj
  have hst : sᶜ = t := by
    ext x
    constructor
    · intro hxs
      rcases huniv (mem_univ x) with h | h
      · exact absurd h hxs
      · exact h
    · intro hxt hxs
      exact (disjoint_left.mp (by simpa [inter_univ] using hdisj) hxs) hxt
  have hs_open : IsOpen s := by rw [← isClosed_compl_iff, hst]; exact ht
  have ht_open : IsOpen t := by
    have hts : tᶜ = s := by rw [← hst, compl_compl]
    rw [← isClosed_compl_iff, hts]; exact hs
  have hs_cl : IsClosed (toOrig '' s) := by
    have : toOrig '' s = closure (toOrig '' s) := by
      rw [← closure_image_eq_of_isOpen hs_open, hs.closure_eq]
    rw [this]; exact isClosed_closure
  have ht_cl : IsClosed (toOrig '' t) := by
    have : toOrig '' t = closure (toOrig '' t) := by
      rw [← closure_image_eq_of_isOpen ht_open, ht.closure_eq]
    rw [this]; exact isClosed_closure
  have hdisj' : Disjoint (toOrig '' s) (toOrig '' t) := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
    have hEq : a = b := toOrig_injective hab.symm
    subst hEq
    exact (disjoint_left.mp (by simpa [inter_univ] using hdisj) ha) hb
  have huniv' : (univ : Set X) ⊆ toOrig '' s ∪ toOrig '' t := by
    intro x _
    rcases huniv (mem_univ (ofOrig x)) with h | h
    · exact Or.inl ⟨ofOrig x, h, rfl⟩
    · exact Or.inr ⟨ofOrig x, h, rfl⟩
  rcases isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ |>.mp
      (PreconnectedSpace.isPreconnected_univ (α := X))
      (toOrig '' s) (toOrig '' t) hs_cl ht_cl huniv' (by simpa [inter_univ] using hdisj') with
      h | h
  · left
    intro x _
    obtain ⟨y, hys, hyx⟩ := h (mem_univ x.val)
    exact toOrig_injective hyx ▸ hys
  · right
    intro x _
    obtain ⟨y, hyt, hyx⟩ := h (mem_univ x.val)
    exact toOrig_injective hyx ▸ hyt

/-- Dispersion points are preserved by the cocountable refinement of a Baire `T₁` nontrivial
space. -/
theorem hasDispersionPoint [BaireSpace X] [T1Space X] [Nontrivial X] [h : HasDispersionPoint X] :
    HasDispersionPoint (CocountableRefinement X) := by
  have : PreconnectedSpace (CocountableRefinement X) := preconnectedSpace
  obtain ⟨p, hp⟩ := h.exists_point
  refine ⟨⟨ofOrig p, ?_⟩⟩
  intro S hSsub hSconn
  have himg_sub : toOrig '' S ⊆ {p}ᶜ := by
    rintro _ ⟨x, hxS, rfl⟩ hx
    exact hSsub hxS (congrArg ofOrig hx)
  have himg_conn : IsPreconnected (toOrig '' S) :=
    hSconn.image toOrig continuous_toOrig.continuousOn
  have himg_subsing : (toOrig '' S).Subsingleton := hp (toOrig '' S) himg_sub himg_conn
  intro a ha b hb
  exact toOrig_injective (himg_subsing ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- `CocountableRefinement X` is not semiregular whenever `X` is separable, Baire, `T₁`,
preconnected, and nontrivial. -/
theorem not_semiregularSpace [BaireSpace X] [T1Space X] [SeparableSpace X]
    [PreconnectedSpace X] [Nontrivial X] : ¬SemiregularSpace (CocountableRefinement X) := by
  intro hsemi
  obtain ⟨A, hAcnt, hAdense⟩ := exists_countable_dense X
  obtain ⟨x₀, _, _⟩ := exists_pair_ne X
  let A' : Set X := A \ {x₀}
  have hA'cnt : A'.Countable := hAcnt.mono sdiff_subset
  have hA'dense : Dense A' := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    have hU'ne : (U \ {x₀}).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      exact not_countable_of_isOpen_nonempty hUo hUne ((countable_singleton x₀).mono hemp)
    obtain ⟨a, ⟨haU, hane⟩, haA⟩ := dense_iff_inter_open.mp hAdense (U \ {x₀})
      (hUo.sdiff isClosed_singleton) hU'ne
    exact ⟨a, haU, haA, hane⟩
  let W : Set (CocountableRefinement X) := {y | y.val ∈ univ \ A'}
  have hWo : IsOpen W := isOpen_sdiff_countable isOpen_univ hA'cnt
  have hx₀W : ofOrig x₀ ∈ W := ⟨mem_univ _, fun h ↦ h.2 rfl⟩
  obtain ⟨V, hVreg, hx₀V, hVW⟩ := hsemi.isTopologicalBasis.mem_nhds_iff.mp (hWo.mem_nhds hx₀W)
  have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  obtain ⟨U, hUo, C, hCc, ⟨hx₀U, _⟩, hUsub⟩ := isOpen_iff.mp hVo (ofOrig x₀) hx₀V
  have hUcl : U ⊆ closure (toOrig '' V) := by
    intro z hzU
    rw [mem_closure_iff]
    intro O hOo hzO
    have hunc : ¬(O ∩ U).Countable :=
      not_countable_of_isOpen_nonempty (hOo.inter hUo) ⟨z, hzO, hzU⟩
    have hne : ((O ∩ U) \ C).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      exact hunc (hCc.mono hemp)
    obtain ⟨w, ⟨hwO, hwU⟩, hwC⟩ := hne
    exact ⟨w, hwO, ofOrig w, hUsub (ofOrig w) ⟨hwU, hwC⟩, rfl⟩
  have hpre_sub : toOrig ⁻¹' U ⊆ closure V := by
    intro y hy
    have hmem : y.val ∈ toOrig '' closure V := by
      rw [closure_image_eq_of_isOpen hVo]
      exact hUcl hy
    obtain ⟨z, hzcl, hzy⟩ := hmem
    exact toOrig_injective hzy ▸ hzcl
  have hpre_V : toOrig ⁻¹' U ⊆ V := by
    rw [← hVreg]
    exact interior_maximal hpre_sub (hUo.preimage continuous_toOrig)
  obtain ⟨a, haU, haA'⟩ := dense_iff_inter_open.mp hA'dense U hUo ⟨x₀, hx₀U⟩
  exact (hVW (hpre_V haU)).2 haA'

/-- `CocountableRefinement X` does not have countable tightness whenever `X` is Baire, `T₁`,
preconnected, and nontrivial. -/
theorem not_countablyTightSpace [BaireSpace X] [T1Space X] [PreconnectedSpace X] [Nontrivial X] :
    ¬CountablyTightSpace (CocountableRefinement X) := by
  intro hct
  obtain ⟨x₀, _, _⟩ := exists_pair_ne X
  have hx₀cl : ofOrig x₀ ∈ closure ({ofOrig x₀}ᶜ : Set (CocountableRefinement X)) := by
    rw [mem_closure_iff]
    intro V hVo hx₀V
    obtain ⟨U, hUo, C, hCc, ⟨hx₀U, _⟩, hUsub⟩ := isOpen_iff.mp hVo (ofOrig x₀) hx₀V
    have hunc : ¬U.Countable := not_countable_of_isOpen_nonempty hUo ⟨x₀, hx₀U⟩
    have hne : (U \ insert x₀ C).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      exact hunc ((hCc.insert x₀).mono hemp)
    obtain ⟨z, hzU, hznot⟩ := hne
    have hzx₀ : z ≠ x₀ := fun h ↦ hznot (Or.inl h)
    have hzC : z ∉ C := fun h ↦ hznot (Or.inr h)
    exact ⟨ofOrig z, hUsub (ofOrig z) ⟨hzU, hzC⟩, fun h ↦ hzx₀ (congrArg toOrig h)⟩
  obtain ⟨C, hCsub, hCcnt, hx₀C⟩ := hct.out ({ofOrig x₀}ᶜ) (ofOrig x₀) hx₀cl
  rw [(isClosed_of_countable hCcnt).closure_eq] at hx₀C
  exact hCsub hx₀C rfl

/-- `CocountableRefinement X` is not countably metacompact whenever `X` is separable, Baire, `T₁`,
preconnected, and nontrivial. -/
theorem not_countablyMetacompactSpace [BaireSpace X] [T1Space X] [SeparableSpace X]
    [PreconnectedSpace X] [Nontrivial X] :
    ¬CountablyMetacompactSpace (CocountableRefinement X) := by
  classical
  intro hcm
  obtain ⟨A, hAcnt, hAdense⟩ := exists_countable_dense X
  obtain ⟨x₀, _, _⟩ := exists_pair_ne X
  have hAne : A.Nonempty := by
    obtain ⟨a, _, haA⟩ := dense_iff_inter_open.mp hAdense univ isOpen_univ ⟨x₀, mem_univ _⟩
    exact ⟨a, haA⟩
  obtain ⟨f, hf⟩ := hAcnt.exists_eq_range hAne
  let U₀ : Set (CocountableRefinement X) := {y | y.val ∈ univ \ A}
  let Ua : X → Set (CocountableRefinement X) := fun a ↦ {y | y.val ∈ univ \ (A \ {a})}
  let 𝒰 : Set (Set (CocountableRefinement X)) := insert U₀ (Ua '' A)
  have h𝒰cnt : 𝒰.Countable := (hAcnt.image Ua).insert U₀
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨a, _, rfl⟩)
    · exact isOpen_sdiff_countable isOpen_univ hAcnt
    · exact isOpen_sdiff_countable isOpen_univ (hAcnt.mono sdiff_subset)
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hyA : y.val ∈ A
    · exact ⟨Ua y.val, Or.inr ⟨y.val, hyA, rfl⟩, ⟨mem_univ _, fun h ↦ h.2 rfl⟩⟩
    · exact ⟨U₀, Or.inl rfl, ⟨mem_univ _, hyA⟩⟩
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱pf, h𝒱ref⟩ := hcm.pointFinite_refinement 𝒰 h𝒰cnt h𝒰o h𝒰cov
  have hpick : ∀ a : A, ∃ V ∈ 𝒱, ofOrig a.val ∈ V ∧
      ∃ W : Set X, IsOpen W ∧ ∃ C : Set X, C.Countable ∧
        a.val ∈ W \ C ∧ ∀ y : CocountableRefinement X, y.val ∈ W \ C → y ∈ V := by
    intro a
    have hmem : ofOrig a.val ∈ ⋃₀ 𝒱 := h𝒱cov.symm ▸ mem_univ _
    obtain ⟨V, hV𝒱, haV⟩ := mem_sUnion.mp hmem
    obtain ⟨W, hWo, C, hCc, haWC, hsub⟩ := isOpen_iff.mp (h𝒱o V hV𝒱) (ofOrig a.val) haV
    exact ⟨V, hV𝒱, haV, W, hWo, C, hCc, haWC, hsub⟩
  choose V hV𝒱 haV W hWo C hCc haWC hsub using hpick
  have hV_inj : Function.Injective V := by
    intro a b hab
    obtain ⟨u, hu𝒰, hVu⟩ := h𝒱ref (V a) (hV𝒱 a)
    rcases hu𝒰 with rfl | ⟨c, hcA, rfl⟩
    · exact absurd a.property (hVu (haV a)).2
    · have hac : a.val = c := by
        by_contra hne
        exact (hVu (haV a)).2 ⟨a.property, hne⟩
      have hbc : b.val = c := by
        by_contra hne
        have hbVa : ofOrig b.val ∈ V a := hab ▸ haV b
        exact (hVu hbVa).2 ⟨b.property, hne⟩
      exact Subtype.ext (hac.trans hbc.symm)
  let G : ℕ → Set X := fun m ↦ ⋃ (a : A) (_ : a.val ∉ f '' (Finset.range m : Set ℕ)), W a
  have hGo : ∀ m : ℕ, IsOpen (G m) := fun m ↦
    isOpen_iUnion fun a ↦ isOpen_iUnion fun _ ↦ hWo a
  have hGdense : ∀ m : ℕ, Dense (G m) := fun m ↦ by
    rw [dense_iff_inter_open]
    intro O hOo hOne
    have hFfin : (f '' (Finset.range m : Set ℕ)).Finite := (Finset.finite_toSet _).image f
    have hO'ne : (O \ (f '' (Finset.range m : Set ℕ))).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      exact not_countable_of_isOpen_nonempty hOo hOne (hFfin.countable.mono hemp)
    obtain ⟨a, ⟨haO, hanot⟩, haA⟩ := dense_iff_inter_open.mp hAdense
      (O \ (f '' (Finset.range m : Set ℕ))) (hOo.sdiff hFfin.isClosed) hO'ne
    exact ⟨a, haO, mem_iUnion.mpr ⟨⟨a, haA⟩, mem_iUnion.mpr ⟨hanot, (haWC ⟨a, haA⟩).1⟩⟩⟩
  let Call : Set X := ⋃ a : A, C a
  have hCall_cnt : Call.Countable := by
    have : Countable A := hAcnt.to_subtype
    exact countable_iUnion hCc
  have hCall_compl_dense : Dense Callᶜ := by
    by_cases hne : Call.Nonempty
    · obtain ⟨g, hg⟩ := hCall_cnt.exists_eq_range hne
      have hdg : ∀ n : ℕ, Dense ({g n}ᶜ : Set X) := fun n ↦ by
        rw [dense_iff_inter_open]
        intro O hOo hOne
        have hne' : (O \ {g n}).Nonempty := by
          by_contra hemp
          rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
          exact not_countable_of_isOpen_nonempty hOo hOne ((countable_singleton (g n)).mono hemp)
        obtain ⟨z, hzO, hzne⟩ := hne'
        exact ⟨z, hzO, hzne⟩
      have hi := dense_iInter_of_isOpen (fun n ↦ isClosed_singleton.isOpen_compl) hdg
      have heq : (⋂ n : ℕ, ({g n}ᶜ : Set X)) = Callᶜ := by rw [hg]; ext z; simp [eq_comm]
      rwa [heq] at hi
    · rw [not_nonempty_iff_eq_empty.mp hne, compl_empty]
      exact dense_univ
  have hGint : Dense (⋂ m : ℕ, G m) := dense_iInter_of_isOpen hGo hGdense
  have hboth : Dense ((⋂ m : ℕ, G m) ∩ Callᶜ) := by
    have h1 : (⋂ m : ℕ, G m) ∈ residual X :=
      mem_residual.mpr ⟨⋂ m : ℕ, G m, subset_rfl, IsGδ.iInter fun m ↦ (hGo m).isGδ, hGint⟩
    have h2 : Callᶜ ∈ residual X := by
      by_cases hne : Call.Nonempty
      · obtain ⟨g, hg⟩ := hCall_cnt.exists_eq_range hne
        have heq : Callᶜ = ⋂ n : ℕ, ({g n}ᶜ : Set X) := by rw [hg]; ext z; simp [eq_comm]
        rw [heq]
        exact mem_residual.mpr ⟨⋂ n : ℕ, ({g n}ᶜ : Set X), subset_rfl,
          IsGδ.iInter (fun n ↦ isClosed_singleton.isOpen_compl.isGδ),
          heq ▸ hCall_compl_dense⟩
      · rw [not_nonempty_iff_eq_empty.mp hne, compl_empty]
        exact univ_mem
    exact dense_of_mem_residual (Filter.inter_mem h1 h2)
  obtain ⟨x, _, hxG, hxC⟩ := dense_iff_inter_open.mp hboth univ isOpen_univ ⟨x₀, mem_univ _⟩
  let hits : Set A := {a : A | x ∈ W a}
  have hhits_inf : hits.Infinite := by
    intro hfin
    have himg_fin : (Subtype.val '' hits).Finite := hfin.image Subtype.val
    have hsub_range : Subtype.val '' hits ⊆ range f := by
      rintro _ ⟨a, _, rfl⟩
      rw [← hf]
      exact a.property
    have hex : ∀ z : Subtype.val '' hits, ∃ n : ℕ, f n = z.val := fun z ↦ hsub_range z.property
    choose idx hidx using hex
    have : Fintype (Subtype.val '' hits) := himg_fin.fintype
    let M : ℕ := (Finset.univ.sup idx) + 1
    have hxM : x ∈ G M := mem_iInter.mp hxG M
    obtain ⟨a, ha⟩ := mem_iUnion.mp hxM
    obtain ⟨hanot, hxWa⟩ := mem_iUnion.mp ha
    have ha_in : a.val ∈ Subtype.val '' hits := ⟨a, hxWa, rfl⟩
    have hlt : idx ⟨a.val, ha_in⟩ < M :=
      Nat.lt_succ_of_le
        (Finset.le_sup (f := idx) (Finset.mem_univ (⟨a.val, ha_in⟩ : ↥(Subtype.val '' hits))))
    exact hanot ⟨idx ⟨a.val, ha_in⟩, Finset.mem_coe.mpr (Finset.mem_range.mpr hlt),
      hidx ⟨a.val, ha_in⟩⟩
  have hfin_pf : {v : 𝒱 | ofOrig x ∈ (v : Set (CocountableRefinement X))}.Finite := h𝒱pf (ofOrig x)
  let φ : A → 𝒱 := fun a ↦ ⟨V a, hV𝒱 a⟩
  have hφ_inj : Function.Injective φ := fun a b h ↦ hV_inj (congrArg Subtype.val h)
  have hφ_sub : φ '' hits ⊆ {v : 𝒱 | ofOrig x ∈ (v : Set (CocountableRefinement X))} := by
    rintro _ ⟨a, ha, rfl⟩
    have hxCa : x ∉ C a := fun h ↦ hxC (mem_iUnion.mpr ⟨a, h⟩)
    exact hsub a (ofOrig x) ⟨ha, hxCa⟩
  exact hhits_inf ((hfin_pf.subset hφ_sub).of_finite_image hφ_inj.injOn)

/-- Non-strong-connectedness lifts to `CocountableRefinement X`. -/
theorem not_stronglyConnectedSpace (h : ¬StronglyConnectedSpace X) :
    ¬StronglyConnectedSpace (CocountableRefinement X) := fun hsc ↦
  h ⟨fun f x y ↦ hsc.apply_eq_apply (f.comp ⟨toOrig, continuous_toOrig⟩) (ofOrig x) (ofOrig y)⟩

/-- Non-pseudocompactness lifts to `CocountableRefinement X`. -/
theorem not_pseudocompactSpace (h : ¬PseudocompactSpace X) :
    ¬PseudocompactSpace (CocountableRefinement X) := fun hp ↦
  h ⟨fun f ↦ by
    have ⟨hup, hlo⟩ := hp.bddAbove_and_bddBelow_range (f.comp ⟨toOrig, continuous_toOrig⟩)
    refine ⟨?_, ?_⟩
    · obtain ⟨M, hM⟩ := hup
      exact ⟨M, by rintro _ ⟨x, rfl⟩; exact hM ⟨ofOrig x, rfl⟩⟩
    · obtain ⟨m, hm⟩ := hlo
      exact ⟨m, by rintro _ ⟨x, rfl⟩; exact hm ⟨ofOrig x, rfl⟩⟩⟩

end CocountableRefinement

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Operators.CoreSumTransfers
section _Consolidated_003

/-!
# Remaining transfer theorems for disjoint sums

Proves that disjoint sums preserve and reflect full `T₄` normality and having a
sigma-locally finite base.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoreSumTransfers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Disjoint sums of fully `T₄` spaces are fully `T₄`. -/
theorem fullyT4Space_sum [FullyT4Space X] [FullyT4Space Y] : FullyT4Space (X ⊕ Y) := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨VX, hVXo, hVX, hVXstar⟩ := FullyT4Space.pointStar_refinement (X := X)
    ((fun u ↦ Sum.inl ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inl)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ (Sum.inl x))
      exact mem_sUnion.2 ⟨Sum.inl ⁻¹' u, mem_image_of_mem _ hu, hxu⟩)
  obtain ⟨VY, hVYo, hVY, hVYstar⟩ := FullyT4Space.pointStar_refinement (X := Y)
    ((fun u ↦ Sum.inr ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inr)
    (eq_univ_of_forall fun y ↦ by
      obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU ▸ mem_univ (Sum.inr y))
      exact mem_sUnion.2 ⟨Sum.inr ⁻¹' u, mem_image_of_mem _ hu, hyu⟩)
  refine ⟨((fun v ↦ Sum.inl '' v) '' VX) ∪ ((fun v ↦ Sum.inr '' v) '' VY), ?_, ?_, ?_⟩
  · rintro w (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩)
    · exact isOpenMap_inl _ (hVXo v hv)
    · exact isOpenMap_inr _ (hVYo v hv)
  · refine eq_univ_of_forall fun z ↦ ?_
    rcases z with x | y
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVX ▸ mem_univ x)
      exact mem_sUnion.2 ⟨Sum.inl '' v, Or.inl (mem_image_of_mem _ hv), mem_image_of_mem _ hxv⟩
    · obtain ⟨v, hv, hyv⟩ := mem_sUnion.1 (hVY ▸ mem_univ y)
      exact mem_sUnion.2 ⟨Sum.inr '' v, Or.inr (mem_image_of_mem _ hv), mem_image_of_mem _ hyv⟩
  · intro z
    rcases z with x | y
    · obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hVXstar x
      refine ⟨u, hu, ?_⟩
      rintro w (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩) hxw z' hz'w
      · rcases hxw with ⟨x', hx', hxx'⟩
        rcases hz'w with ⟨x'', hx'', rfl⟩
        have hx : x ∈ v := (Sum.inl_injective hxx') ▸ hx'
        exact hsub v hv hx hx''
      · rcases hxw with ⟨y', _, hy'⟩
        exact (Sum.inr_ne_inl hy').elim
    · obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hVYstar y
      refine ⟨u, hu, ?_⟩
      rintro w (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩) hyw z' hz'w
      · rcases hyw with ⟨x', _, hx'⟩
        exact (Sum.inl_ne_inr hx').elim
      · rcases hyw with ⟨y', hy', hyy'⟩
        rcases hz'w with ⟨y'', hy'', rfl⟩
        have hy : y ∈ v := (Sum.inr_injective hyy') ▸ hy'
        exact hsub v hv hy hy''

/-- A disjoint sum is fully `T₄` iff both summands are. -/
theorem fullyT4Space_sum_iff :
    FullyT4Space (X ⊕ Y) ↔ FullyT4Space X ∧ FullyT4Space Y := by
  constructor
  · intro h
    exact ⟨fullyT4Space_of_isClosedEmbedding (e := (Sum.inl : X → X ⊕ Y)) IsClosedEmbedding.inl,
      fullyT4Space_of_isClosedEmbedding (e := (Sum.inr : Y → X ⊕ Y)) IsClosedEmbedding.inr⟩
  · rintro ⟨hX, hY⟩
    exact fullyT4Space_sum

/-- Disjoint sums preserve having a sigma-locally finite base. -/
theorem sigmaLocallyFiniteBase_sum [SigmaLocallyFiniteBase X] [SigmaLocallyFiniteBase Y] :
    SigmaLocallyFiniteBase (X ⊕ Y) := by
  obtain ⟨B, hB, hbf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  obtain ⟨C, hC, hcf⟩ := SigmaLocallyFiniteBase.exists_basis (X := Y)
  let F : ℕ → Set (Set (X ⊕ Y)) := fun n ↦
    ((fun u ↦ Sum.inl '' u) '' B n) ∪ ((fun v ↦ Sum.inr '' v) '' C n)
  refine ⟨⟨F, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro w hw
      obtain ⟨n, hn⟩ := mem_iUnion.1 hw
      rcases hn with ⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩
      · exact isOpenMap_inl _ (hB.isOpen (mem_iUnion.2 ⟨n, hu⟩))
      · exact isOpenMap_inr _ (hC.isOpen (mem_iUnion.2 ⟨n, hv⟩))
    · intro z s hz hs
      rcases z with x | y
      · obtain ⟨u, hu, hxu, hus⟩ := hB.exists_subset_of_mem_open hz (hs.preimage continuous_inl)
        obtain ⟨n, hn⟩ := mem_iUnion.1 hu
        refine ⟨Sum.inl '' u, mem_iUnion.2 ⟨n, Or.inl (mem_image_of_mem _ hn)⟩,
          mem_image_of_mem _ hxu, image_subset_iff.2 hus⟩
      · obtain ⟨v, hv, hyv, hvs⟩ := hC.exists_subset_of_mem_open hz (hs.preimage continuous_inr)
        obtain ⟨n, hn⟩ := mem_iUnion.1 hv
        refine ⟨Sum.inr '' v, mem_iUnion.2 ⟨n, Or.inr (mem_image_of_mem _ hn)⟩,
          mem_image_of_mem _ hyv, image_subset_iff.2 hvs⟩
  · intro n z
    rcases z with x | y
    · obtain ⟨u, hu, huf⟩ := hbf n x
      refine ⟨Sum.inl '' u, isOpenMap_inl.image_mem_nhds hu, ?_⟩
      have hsub : {w : F n | ((w : Set (X ⊕ Y)) ∩ Sum.inl '' u).Nonempty} ⊆
          (fun b : B n ↦ (⟨Sum.inl '' (b : Set X),
            Or.inl (mem_image_of_mem _ b.property)⟩ : F n)) ''
            {b : B n | ((b : Set X) ∩ u).Nonempty} := by
        rintro ⟨w, hw⟩ ⟨z', hz'w, x', hx'u, rfl⟩
        rcases hw with ⟨b, hb, rfl⟩ | ⟨c, hc, rfl⟩
        · rcases hz'w with ⟨x'', hx''b, hxx⟩
          have hx'b : x' ∈ b := (Sum.inl_injective hxx) ▸ hx''b
          exact ⟨⟨b, hb⟩, ⟨x', hx'b, hx'u⟩, rfl⟩
        · rcases hz'w with ⟨y', _, hy'⟩
          exact (Sum.inr_ne_inl hy').elim
      exact (huf.image _).subset hsub
    · obtain ⟨v, hv, hvf⟩ := hcf n y
      refine ⟨Sum.inr '' v, isOpenMap_inr.image_mem_nhds hv, ?_⟩
      have hsub : {w : F n | ((w : Set (X ⊕ Y)) ∩ Sum.inr '' v).Nonempty} ⊆
          (fun c : C n ↦ (⟨Sum.inr '' (c : Set Y),
            Or.inr (mem_image_of_mem _ c.property)⟩ : F n)) ''
            {c : C n | ((c : Set Y) ∩ v).Nonempty} := by
        rintro ⟨w, hw⟩ ⟨z', hz'w, y', hy'v, rfl⟩
        rcases hw with ⟨b, hb, rfl⟩ | ⟨c, hc, rfl⟩
        · rcases hz'w with ⟨x', _, hx'⟩
          exact (Sum.inl_ne_inr hx').elim
        · rcases hz'w with ⟨y'', hy''c, hyy⟩
          have hy'c : y' ∈ c := (Sum.inr_injective hyy) ▸ hy''c
          exact ⟨⟨c, hc⟩, ⟨y', hy'c, hy'v⟩, rfl⟩
      exact (hvf.image _).subset hsub

/-- A disjoint sum has a sigma-locally finite base iff both summands do. -/
theorem sigmaLocallyFiniteBase_sum_iff :
    SigmaLocallyFiniteBase (X ⊕ Y) ↔ SigmaLocallyFiniteBase X ∧ SigmaLocallyFiniteBase Y := by
  constructor
  · intro h
    exact ⟨sigmaLocallyFiniteBase_of_isInducing
        (f := (Sum.inl : X → X ⊕ Y)) IsEmbedding.inl.isInducing,
      sigmaLocallyFiniteBase_of_isInducing
        (f := (Sum.inr : Y → X ⊕ Y)) IsEmbedding.inr.isInducing⟩
  · rintro ⟨hX, hY⟩
    exact sigmaLocallyFiniteBase_sum

end TopologyByExample.CoreSumTransfers

end

end _Consolidated_003

-- Source: TopologyByExample.Operators.CountablePower
section _Consolidated_004

/-!
# Countable powers

This file collects how the countable power `ℕ → X` of a space `X` inherits, or fails to inherit,
countability and compactness properties.

A product of nonempty spaces that is weakly locally compact has only finitely many non-compact
factors: a compact neighbourhood of a point contains a basic open set, which constrains only
finitely many coordinates, and so projects onto every other factor. In particular a countable
power `ℕ → X` is weakly locally compact if and only if `X` is compact.

A product of nonempty spaces that is σ-compact also has only finitely many non-compact factors,
by a diagonal argument: given compact sets `K₀, K₁, …` and distinct non-compact factors
`Y i₀, Y i₁, …`, the projection of `Kₙ` to `Y iₙ` is compact, so it misses some point `yₙ`, and a
point of the product with coordinate `yₙ` at `iₙ` lies in no `Kₙ`. In particular `ℕ → X` is
σ-compact if and only if `X` is compact.

The diagonal map `X → (ℕ → X)` is a closed embedding, so `ℕ → X` is first countable, second
countable, metrizable or Hausdorff if and only if `X` is; and the projection to a coordinate is a
continuous surjection when `X` is nonempty, so `ℕ → X` is separable or sequentially compact if
and only if `X` is, and `X` is Lindelöf or countably compact if `ℕ → X` is.

## Main statements

* `TopologyByExample.finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi`: if a
  product of nonempty spaces is weakly locally compact, all but finitely many of its factors are
  compact.
* `TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff`: a countable power `ℕ → X` is weakly
  locally compact if and only if `X` is compact.
* `TopologyByExample.finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi`: if a product of
  nonempty spaces is σ-compact, all but finitely many of its factors are compact.
* `TopologyByExample.sigmaCompactSpace_pi_nat_iff`: a countable power `ℕ → X` is σ-compact if
  and only if `X` is compact.
* `TopologyByExample.firstCountableTopology_pi_nat_iff`,
  `TopologyByExample.secondCountableTopology_pi_nat_iff`,
  `TopologyByExample.separableSpace_pi_nat_iff`, `TopologyByExample.metrizableSpace_pi_nat_iff`,
  `TopologyByExample.t2Space_pi_nat_iff`, `TopologyByExample.seqCompactSpace_pi_nat_iff`: `ℕ → X`
  has each of these properties if and only if `X` has it.
* `TopologyByExample.lindelofSpace_of_lindelofSpace_pi_nat`,
  `TopologyByExample.countablyCompactSpace_of_countablyCompactSpace_pi_nat`: the Lindelöf property
  and countable compactness pass from `ℕ → X` down to `X`.

(The companion statement for compactness, `TopologyByExample.compactSpace_pi_nat_iff`, is in
`TopologyByExample.Theorems.Compactness`.)
* The further properties: `TopologyByExample.functionallyHausdorffSpace_pi_nat_iff`,
  `TopologyByExample.semiregularSpace_pi_nat`,
  `TopologyByExample.pseudocompactSpace_of_pseudocompactSpace_pi_nat`,
  `TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff`,
  `TopologyByExample.not_isMeagre_univ_of_pi_nat`,
  `TopologyByExample.preirreducibleSpace_pi_nat_iff` (and its ultraconnected and strongly connected
  relatives), `TopologyByExample.scatteredSpace_pi_nat_iff`,
  `TopologyByExample.discreteTopology_pi_nat_iff`,
  `TopologyByExample.totallyPathDisconnectedSpace_pi_nat_iff`,
  `TopologyByExample.ccc_of_ccc_pi_nat`.

## Separation axioms

The countable power `ℕ → X` is T₀, R₀, T₁, T₂½, regular or completely regular if and only if `X`
is (`TopologyByExample.t0Space_pi_nat_iff`, ...,
`TopologyByExample.completelyRegularSpace_pi_nat_iff`);
normality, complete normality and perfect normality pass from the power to `X`
(`TopologyByExample.normalSpace_of_normalSpace_pi_nat`, ...), a retract and a subspace.

## Connectedness properties

`ℕ → X` is connected, path connected, totally disconnected, totally separated or
zero-dimensional if and only if `X` is (`TopologyByExample.preconnectedSpace_pi_nat_iff`, ...,
`TopologyByExample.zeroDimensionalSpace_pi_nat_iff`). It is locally connected if and only if `X`
is locally connected and connected, and locally path connected if and only if `X` is locally
path connected and path connected (`TopologyByExample.locallyConnectedSpace_pi_nat_iff`,
`TopologyByExample.locallyPathConnectedSpace_pi_nat_iff`), by Mathlib's criteria for arbitrary
products: all but finitely many factors must be connected. None of these needs `X` nonempty.

## Tags

weakly locally compact, σ-compact, product, countable power, Tychonoff, diagonal argument

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- If a product of nonempty spaces is weakly locally compact, then all but finitely many of the
factors are compact. -/
theorem finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi {ι : Type*}
    {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)] [∀ i, Nonempty (Y i)]
    [WeaklyLocallyCompactSpace (∀ i, Y i)] : {i | ¬CompactSpace (Y i)}.Finite := by
  classical
  let x : ∀ i, Y i := fun _ ↦ Classical.arbitrary _
  obtain ⟨N, hN, hNx⟩ := exists_compact_mem_nhds x
  rw [nhds_pi, Filter.mem_pi] at hNx
  obtain ⟨I, hI, t, ht, hIt⟩ := hNx
  refine hI.subset fun i hi ↦ by_contra fun hiI ↦ hi <| isCompact_univ_iff.1 ?_
  have : Function.eval i '' N = univ := eq_univ_of_forall fun y ↦
    ⟨Function.update x i y, hIt fun j hj ↦ by
      rw [Function.update_of_ne (ne_of_mem_of_not_mem hj hiI)]
      exact mem_of_mem_nhds (ht j), by simp⟩
  exact this ▸ hN.image (continuous_apply i)

variable {X : Type*} [TopologicalSpace X]

/-- A countable power `ℕ → X` is weakly locally compact if and only if `X` is compact. -/
theorem weaklyLocallyCompactSpace_pi_nat_iff :
    WeaklyLocallyCompactSpace (ℕ → X) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · by_contra h
    exact infinite_univ (finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi
      (Y := fun _ : ℕ ↦ X) |>.subset fun _ _ ↦ h)

/-- If a product of nonempty spaces is σ-compact, then all but finitely many of the factors are
compact. -/
theorem finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi {ι : Type*}
    {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)] [∀ i, Nonempty (Y i)]
    [SigmaCompactSpace (∀ i, Y i)] : {i | ¬CompactSpace (Y i)}.Finite := by
  classical
  set S := {i | ¬CompactSpace (Y i)}
  by_contra hS
  let e : ℕ ↪ S := Set.Infinite.natEmbedding S hS
  let n : ι → ℕ := Function.invFun fun k ↦ (e k : ι)
  have hn (k : ℕ) : n (e k) = k :=
    Function.leftInverse_invFun (fun _ _ h ↦ e.injective (Subtype.ext h)) k
  -- The projection of a compact set to a non-compact factor is not the whole factor.
  have key (i : ι) (hi : i ∈ S) (k : ℕ) :
      ∃ y : Y i, y ∉ Function.eval i '' compactCovering (∀ i, Y i) k := by
    by_contra! h
    exact hi <| isCompact_univ_iff.1 <| (eq_univ_of_forall h) ▸
      (isCompact_compactCovering _ k).image (continuous_apply i)
  let x : ∀ i, Y i := fun i ↦
    if hi : i ∈ S then (key i hi (n i)).choose else Classical.arbitrary _
  have hx (i : ι) (hi : i ∈ S) : x i ∉ Function.eval i '' compactCovering (∀ i, Y i) (n i) := by
    simpa only [x, hi, dite_true] using (key i hi (n i)).choose_spec
  obtain ⟨k, hk⟩ := mem_iUnion.1 (iUnion_compactCovering (∀ i, Y i) ▸ mem_univ x)
  have := hx (e k) (e k).property
  rw [hn k] at this
  exact this ⟨x, hk, rfl⟩

/-- A countable power `ℕ → X` is σ-compact if and only if `X` is compact. -/
theorem sigmaCompactSpace_pi_nat_iff : SigmaCompactSpace (ℕ → X) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · by_contra h
    exact infinite_univ (finite_setOf_not_compactSpace_of_sigmaCompactSpace_pi
      (Y := fun _ : ℕ ↦ X) |>.subset fun _ _ ↦ h)

/-- The diagonal map of `X` into its countable power, sending a point to the constant sequence, is
an embedding. -/
theorem isEmbedding_const_pi_nat : IsEmbedding (fun x : X ↦ fun _ : ℕ ↦ x) :=
  have hc : Continuous (fun x : X ↦ fun _ : ℕ ↦ x) := continuous_pi fun _ ↦ continuous_id
  ⟨.of_comp hc (continuous_apply 0) IsInducing.id, fun _ _ h ↦ congrFun h 0⟩

/-- A countable power `ℕ → X` is first countable if and only if `X` is. -/
theorem firstCountableTopology_pi_nat_iff :
    FirstCountableTopology (ℕ → X) ↔ FirstCountableTopology X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.firstCountableTopology, fun _ ↦ inferInstance⟩

/-- A countable power `ℕ → X` is second countable if and only if `X` is. -/
theorem secondCountableTopology_pi_nat_iff :
    SecondCountableTopology (ℕ → X) ↔ SecondCountableTopology X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.isInducing.secondCountableTopology, fun _ ↦ inferInstance⟩

/-- A countable product of metrizable spaces is metrizable. -/
instance metrizableSpace_pi_countable {ι : Type*} [Countable ι] {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, MetrizableSpace (Y i)] : MetrizableSpace (∀ i, Y i) :=
  let := Encodable.ofCountable ι
  let := fun i ↦ metrizableSpaceMetric (Y i)
  let := PiCountable.metricSpace (F := Y)
  inferInstance

/-- A countable power `ℕ → X` is metrizable if and only if `X` is. -/
theorem metrizableSpace_pi_nat_iff : MetrizableSpace (ℕ → X) ↔ MetrizableSpace X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.metrizableSpace, fun _ ↦ inferInstance⟩

/-- A countable power `ℕ → X` is Hausdorff if and only if `X` is. -/
theorem t2Space_pi_nat_iff : T2Space (ℕ → X) ↔ T2Space X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.t2Space, fun _ ↦ inferInstance⟩

/-- A countable power `ℕ → X` is separable if and only if `X` is. -/
theorem separableSpace_pi_nat_iff : SeparableSpace (ℕ → X) ↔ SeparableSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · exact DenseRange.separableSpace (f := Function.eval 0)
      (Function.Surjective.denseRange fun x : X ↦ ⟨fun _ ↦ x, rfl⟩) (continuous_apply 0)

/-- A countable power `ℕ → X` is sequentially compact if and only if `X` is. -/
theorem seqCompactSpace_pi_nat_iff : SeqCompactSpace (ℕ → X) ↔ SeqCompactSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨fun _ _ ↦ isEmptyElim (‹ℕ → X› 0)⟩
  · rw [← isSeqCompact_univ_iff]
    have : Function.eval 0 '' (univ : Set (ℕ → X)) = univ :=
      image_univ_of_surjective fun x ↦ ⟨fun _ ↦ x, rfl⟩
    exact this ▸ (isSeqCompact_univ_iff.2 ‹_›).image (continuous_apply 0).seqContinuous

/-- If a countable power `ℕ → X` is Lindelöf, then so is `X`. -/
theorem lindelofSpace_of_lindelofSpace_pi_nat [LindelofSpace (ℕ → X)] : LindelofSpace X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨isLindelof_univ_iff.2 inferInstance |>.of_isClosed_subset isClosed_univ subset_rfl⟩
  · rw [← isLindelof_univ_iff]
    have : Function.eval 0 '' (univ : Set (ℕ → X)) = univ :=
      image_univ_of_surjective fun x ↦ ⟨fun _ ↦ x, rfl⟩
    exact this ▸ (isLindelof_univ_iff.2 ‹_›).image (continuous_apply 0)

/-- If a countable power `ℕ → X` is countably compact, then so is `X`. -/
theorem countablyCompactSpace_of_countablyCompactSpace_pi_nat [CountablyCompactSpace (ℕ → X)] :
    CountablyCompactSpace X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · rw [← isCountablyCompact_univ_iff]
    have : Function.eval 0 '' (univ : Set (ℕ → X)) = univ :=
      image_univ_of_surjective fun x ↦ ⟨fun _ ↦ x, rfl⟩
    exact this ▸ (isCountablyCompact_univ_iff.2 ‹_›).image (continuous_apply 0)

/-! ### Countable powers -/

section PiNatSeparation

variable {X : Type*} [TopologicalSpace X]

/-- The countable power `ℕ → X` is T₀ if and only if `X` is. -/
theorem t0Space_pi_nat_iff : T0Space (ℕ → X) ↔ T0Space X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.t0Space, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is R₀ if and only if `X` is. -/
theorem r0Space_pi_nat_iff : R0Space (ℕ → X) ↔ R0Space X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.isInducing.r0Space, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is T₁ if and only if `X` is. -/
theorem t1Space_pi_nat_iff : T1Space (ℕ → X) ↔ T1Space X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.t1Space, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is T₂½ if and only if `X` is. -/
theorem t25Space_pi_nat_iff : T25Space (ℕ → X) ↔ T25Space X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.t25Space, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is regular if and only if `X` is. -/
theorem regularSpace_pi_nat_iff : RegularSpace (ℕ → X) ↔ RegularSpace X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.isInducing.regularSpace, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is completely regular if and only if `X` is. -/
theorem completelyRegularSpace_pi_nat_iff :
    CompletelyRegularSpace (ℕ → X) ↔ CompletelyRegularSpace X :=
  ⟨fun _ ↦ isEmbedding_const_pi_nat.isInducing.completelyRegularSpace, fun _ ↦ inferInstance⟩

/-- If the countable power `ℕ → X` is normal, then so is `X`: the constant sequences form a retract
of the power. -/
theorem normalSpace_of_normalSpace_pi_nat [NormalSpace (ℕ → X)] : NormalSpace X :=
  normalSpace_of_leftInverse (f := fun x : X ↦ fun _ : ℕ ↦ x) (g := fun f ↦ f 0)
    isEmbedding_const_pi_nat.continuous (continuous_apply 0) fun _ ↦ rfl

/-- If the countable power `ℕ → X` is completely normal, then so is `X`. -/
theorem completelyNormalSpace_of_completelyNormalSpace_pi_nat
    [CompletelyNormalSpace (ℕ → X)] : CompletelyNormalSpace X :=
  isEmbedding_const_pi_nat.isInducing.completelyNormalSpace

/-- If the countable power `ℕ → X` is perfectly normal, then so is `X`. -/
theorem perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat
    [PerfectlyNormalSpace (ℕ → X)] : PerfectlyNormalSpace X :=
  isEmbedding_const_pi_nat.isInducing.perfectlyNormalSpace

end PiNatSeparation

/-! ### Connectedness properties -/

section PiNatConnectedness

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

end PiNatConnectedness

end TopologyByExample

/-! ### Functional Hausdorffness and semiregularity -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The countable power `ℕ → X` is functionally Hausdorff if and only if `X` is. -/
theorem functionallyHausdorffSpace_pi_nat_iff :
    FunctionallyHausdorffSpace (ℕ → X) ↔ FunctionallyHausdorffSpace X :=
  ⟨fun _ ↦ .of_injective_continuous isEmbedding_const_pi_nat.injective
    isEmbedding_const_pi_nat.continuous, fun _ ↦ inferInstance⟩

/-- The countable power of a semiregular space is semiregular. -/
theorem semiregularSpace_pi_nat [SemiregularSpace X] : SemiregularSpace (ℕ → X) :=
  inferInstance

end TopologyByExample

/-! ### Limit point compactness, pseudocompactness and local relative compactness -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If the countable power `ℕ → X` is pseudocompact, so is `X`. -/
theorem pseudocompactSpace_of_pseudocompactSpace_pi_nat [PseudocompactSpace (ℕ → X)] :
    PseudocompactSpace X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · exact .of_surjective (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩

end TopologyByExample

/-! ### Complete metrizability and second category -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The countable power `ℕ → X` is completely metrizable if and only if `X` is: `X` is a closed
subspace of its countable power (the constant sequences). -/
theorem isCompletelyMetrizableSpace_pi_nat_iff :
    IsCompletelyMetrizableSpace (ℕ → X) ↔ IsCompletelyMetrizableSpace X := by
  refine ⟨fun _ ↦ IsClosedEmbedding.IsCompletelyMetrizableSpace ⟨isEmbedding_const_pi_nat, ?_⟩,
    fun _ ↦ inferInstance⟩
  have : T2Space X := isEmbedding_const_pi_nat.t2Space
  have : range (fun x : X ↦ fun _ : ℕ ↦ x) = ⋂ n : ℕ, {g : ℕ → X | g n = g 0} := by
    ext g
    simp only [mem_range, mem_iInter, mem_ofPred_eq]
    exact ⟨by rintro ⟨x, rfl⟩ _; rfl, fun h ↦ ⟨g 0, funext fun n ↦ (h n).symm⟩⟩
  rw [this]
  exact isClosed_iInter fun n ↦ isClosed_eq (continuous_apply n) (continuous_apply 0)

/-- If the countable power `ℕ → X` is of second category in itself, so is `X`. -/
theorem not_isMeagre_univ_of_pi_nat (h : ¬IsMeagre (univ : Set (ℕ → X))) :
    ¬IsMeagre (univ : Set X) := fun hX ↦ by
  have hc : Continuous fun g : ℕ → X ↦ g 0 := continuous_apply 0
  have ho : IsOpenMap fun g : ℕ → X ↦ g 0 := isOpenMap_eval 0
  exact h (by simpa using hX.preimage_of_isOpenMap hc ho)

end TopologyByExample

/-! ### Hyperconnectedness, ultraconnectedness and strong connectedness -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Countable powers -/

section CountablePower

omit [TopologicalSpace X] in
/-- The evaluation at `0` maps `ℕ → X` onto `X`. -/
private theorem surjective_eval_zero : Function.Surjective fun f : ℕ → X ↦ f 0 :=
  fun x ↦ ⟨fun _ ↦ x, rfl⟩

/-- The countable power `ℕ → X` is hyperconnected if and only if `X` is. -/
theorem preirreducibleSpace_pi_nat_iff : PreirreducibleSpace (ℕ → X) ↔ PreirreducibleSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  exact surjective_eval_zero.preirreducibleSpace (continuous_apply 0)

/-- The countable power `ℕ → X` is ultraconnected if and only if `X` is. -/
theorem ultraconnectedSpace_pi_nat_iff : UltraconnectedSpace (ℕ → X) ↔ UltraconnectedSpace X :=
  ⟨fun _ ↦ ultraconnectedSpace_of_surjective surjective_eval_zero (continuous_apply 0),
    fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is strongly connected if and only if `X` is. -/
theorem stronglyConnectedSpace_pi_nat_iff :
    StronglyConnectedSpace (ℕ → X) ↔ StronglyConnectedSpace X :=
  ⟨fun _ ↦ stronglyConnectedSpace_of_surjective surjective_eval_zero (continuous_apply 0),
    fun _ ↦ inferInstance⟩

end CountablePower

end TopologyByExample

/-! ### Discreteness, scatteredness, extremal disconnectedness and total path disconnectedness -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Countable powers -/

section Power

/-- The countable power `ℕ → X` is scattered if and only if `X` has at most one point. If `a ≠ b`
in `X`, the sequences with values in `{a, b}` form a nonempty set without isolated points:
changing one far-out coordinate of such a sequence gives nearby ones. -/
theorem scatteredSpace_pi_nat_iff : ScatteredSpace (ℕ → X) ↔ Subsingleton X := by
  classical
  refine ⟨fun _ ↦ ⟨fun a b ↦ ?_⟩, fun _ ↦ inferInstance⟩
  by_contra hab
  let S : Set (ℕ → X) := {f | ∀ n, f n = a ∨ f n = b}
  let sw : X → X := fun z ↦ if z = a then b else a
  have hsw : ∀ z, sw z ≠ z := fun z ↦ by
    by_cases hz : z = a
    · simp [sw, hz, Ne.symm hab]
    · simp [sw, hz, Ne.symm hz]
  have hswS : ∀ z, sw z = a ∨ sw z = b := fun z ↦ by
    by_cases hz : z = a
    · simp [sw, hz]
    · simp [sw, hz]
  obtain ⟨f, hf, U, hU, hUS⟩ :=
    ScatteredSpace.exists_isolated (s := S) ⟨fun _ ↦ a, fun _ ↦ Or.inl rfl⟩
  let g : ℕ → ℕ → X := fun k ↦ update f k (sw (f k))
  have hg : Tendsto g atTop (𝓝 f) := tendsto_pi_nhds.2 fun i ↦
    tendsto_const_nhds.congr' ((eventually_ne_atTop i).mono fun k hk ↦
      (update_of_ne hk.symm _ _).symm)
  obtain ⟨k, hk⟩ := (hg.eventually hU).exists
  have hgS : g k ∈ S := fun i ↦ by
    by_cases hi : i = k
    · subst hi
      simpa [g] using hswS (f i)
    · simpa [g, update_of_ne hi] using hf i
  have hgf : g k = f := hUS ⟨hk, hgS⟩
  exact hsw (f k) (by simpa [g] using congrFun hgf k)

/-- The countable power `ℕ → X` is discrete if and only if `X` has at most one point. -/
theorem discreteTopology_pi_nat_iff : DiscreteTopology (ℕ → X) ↔ Subsingleton X :=
  ⟨fun _ ↦ scatteredSpace_pi_nat_iff.1 inferInstance, fun _ ↦ inferInstance⟩

/-- The countable power `ℕ → X` is totally path disconnected if and only if `X` is. -/
theorem totallyPathDisconnectedSpace_pi_nat_iff :
    TotallyPathDisconnectedSpace (ℕ → X) ↔ TotallyPathDisconnectedSpace X :=
  ⟨fun _ ↦ TotallyPathDisconnectedSpace.of_injective (f := fun x : X ↦ fun _ : ℕ ↦ x)
    (fun _ _ h ↦ congrFun h 0) (continuous_pi fun _ ↦ continuous_id), fun _ ↦ inferInstance⟩

end Power

end TopologyByExample

/-! ### Paracompactness, countable paracompactness and the countable chain condition -/

namespace TopologyByExample

open Set Function Topology

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If the countable power `X^ℕ` satisfies the countable chain condition, so does `X`. -/
theorem ccc_of_ccc_pi_nat
    (h : ∀ S : Set (Set (ℕ → X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  ccc_of_continuous_surjective (continuous_apply 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩) h

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Operators.DomainPowers
section _Consolidated_005

/-!
# Specialisation in countable powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Monotone convergence descends along continuous retractions. -/
theorem dSpace_of_retract (s : X → Y) (r : Y → X) (hs : Continuous s)
    (hr : Continuous r) (he : Function.LeftInverse r s) [DSpace Y] : DSpace X where
  t0 := by
    have : T0Space Y := DSpace.t0
    exact (he.isEmbedding hr hs).t0Space
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨y, hy, hc⟩ := DSpace.exists_lub_and_mem_closure _ (hn.image s)
      (directed_image_spec hs hd)
    have hh : r y ∈ closure D := by
      have := image_closure_subset_closure_image hr (mem_image_of_mem r hc)
      rwa [image_image, show (fun x ↦ r (s x)) = id from funext he, image_id] at this
    refine ⟨_, ⟨fun x hx ↦ ?_, fun z hz ↦ ?_⟩, hh⟩
    · simpa only [he x] using (hy.1 _ (mem_image_of_mem s hx)).map hr
    · exact closure_minimal (show D ⊆ closure {z} from fun x hx ↦ hz x hx) isClosed_closure hh

section Pi

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

private theorem le_pi {x y : ∀ i, Z i} :
    SpecLE x y ↔ ∀ i, SpecLE (x i) (y i) := by
  simp only [specLE_iff_specializes, specializes_pi]

private theorem lub_pi {D : Set (∀ i, Z i)} {s : ∀ i, Z i} :
    IsSpecLUB D s ↔ ∀ i, IsSpecLUB ((fun f ↦ f i) '' D) (s i) := by
  classical
  constructor
  · intro h i
    refine ⟨?_, fun z hz ↦ ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact le_pi.mp (h.1 x hx) i
    have hu : SpecLE s (Function.update s i z) := by
      apply h.2
      intro x hx
      apply le_pi.mpr
      intro j
      by_cases hji : j = i
      · subst j
        simpa using hz (x i) ⟨x, hx, rfl⟩
      simpa [hji] using le_pi.mp (h.1 x hx) j
    simpa using le_pi.mp hu i
  intro h
  refine ⟨fun x hx ↦ le_pi.mpr fun i ↦ (h i).1 _ ⟨x, hx, rfl⟩, fun z hz ↦ le_pi.mpr fun i ↦ ?_⟩
  apply (h i).2
  rintro _ ⟨x, hx, rfl⟩
  exact le_pi.mp (hz x hx) i

private theorem closure_of_directed_pi {D : Set (∀ i, Z i)} (hn : D.Nonempty)
    (hd : DirectedOn SpecLE D) {x : ∀ i, Z i}
    (hc : ∀ i, x i ∈ closure ((fun f ↦ f i) '' D)) : x ∈ closure D := by
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hu
  have hits (J : Finset ι) (hJ : J ⊆ I) : ∃ f ∈ D, ∀ i ∈ J, f i ∈ V i := by
    classical
    induction J using Finset.induction_on with
    | empty =>
      obtain ⟨z, hz⟩ := hn
      exact ⟨z, hz, by simp⟩
    | @insert i J hi ih =>
      obtain ⟨f, hf, hf'⟩ := ih (Finset.Subset.trans (Finset.subset_insert i J) hJ)
      obtain ⟨hoi, hxi⟩ := hv i (hJ (Finset.mem_insert_self i J))
      obtain ⟨_, hgi, g, hg, rfl⟩ := mem_closure_iff.mp (hc i) _ hoi hxi
      obtain ⟨z, hz, hfz, hgz⟩ := hd f hf g hg
      refine ⟨z, hz, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj'
      · exact specLE_iff_forall_isOpen.mp (le_pi.mp hgz _) _ hoi hgi
      exact specLE_iff_forall_isOpen.mp (le_pi.mp hfz j) _ (hv j (hJ hj)).1 (hf' j hj')
  obtain ⟨f, hf, hf'⟩ := hits I (Finset.Subset.refl _)
  exact ⟨f, hsub hf', hf⟩

/-- Arbitrary products preserve monotone convergence. -/
theorem dSpace_pi [∀ i, DSpace (Z i)] : DSpace (∀ i, Z i) where
  t0 := by
    have : ∀ i, T0Space (Z i) := fun _ ↦ DSpace.t0
    infer_instance
  exists_lub_and_mem_closure D hn hd := by
    choose x hx hc using fun i : ι ↦ DSpace.exists_lub_and_mem_closure _
      (hn.image fun f ↦ f i) (directed_image_spec (continuous_apply i) hd)
    exact ⟨x, lub_pi.mpr hx, closure_of_directed_pi hn hd hc⟩

end Pi

/-- A countable power is a d-space exactly when its factor is. -/
theorem dSpace_countablePower_iff : DSpace (ℕ → X) ↔ DSpace X :=
  ⟨fun _ ↦ dSpace_of_retract (fun x _ ↦ x) (fun f ↦ f (0 : ℕ))
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply _) (fun _ ↦ rfl),
    fun _ ↦ dSpace_pi⟩

private theorem fresh {x : ℕ → X} {U : Set (ℕ → X)} (ho : IsOpen U) (hu : x ∈ U) :
    ∃ n, ∀ y : X, Function.update x n y ∈ U := by
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hu
  obtain ⟨n, hn⟩ := I.finite_toSet.exists_notMem
  refine ⟨n, fun y ↦ hsub fun i hi ↦ ?_⟩
  have : i ≠ n := by rintro rfl; exact hn hi
  simpa [this] using (hv i hi).2

/-- Local closedness of points in a countable power is equivalent to T₁ of the factor. -/
theorem tdSpace_countablePower_iff : TDSpace (ℕ → X) ↔ T1Space X := by
  refine ⟨fun h ↦ t1Space_iff_specializes_imp_eq.mpr fun x y hxy ↦ ?_,
    fun _ ↦ tdSpace_of_t1Space⟩
  let f : ℕ → X := fun _ ↦ x
  obtain ⟨U, F, ho, hc, he⟩ := h.isLocallyClosed_singleton f
  have hf : f ∈ U ∩ F := by rw [← he]; exact mem_singleton _
  obtain ⟨n, hn⟩ := fresh ho hf.1
  have hspec : f ⤳ Function.update f n y := by
    apply specializes_pi.mpr
    intro i
    by_cases hi : i = n
    · subst i; simpa [f] using hxy
    simpa [hi] using specializes_refl (f i)
  have heq : Function.update f n y = f := show Function.update f n y ∈ ({f} : Set (ℕ → X)) by
    rw [he]
    exact ⟨hn _, hspec.mem_closed hc hf.2⟩
  simpa [f] using congrFun heq.symm n

private theorem open_of_scott_power [ScottTopologySpace (ℕ → X)] {U : Set X}
    (h : IsScottOpenSpec U) : IsOpen U := by
  let p : (ℕ → X) → X := fun f ↦ f 0
  have ho : IsOpen (p ⁻¹' U) := by
    apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
    refine ⟨isSaturated_iff_forall_specLE.mpr fun f hf g hfg ↦
      isSaturated_iff_forall_specLE.mp h.1 _ hf _ (le_pi.mp hfg 0), ?_⟩
    intro D hn hd s hs hu
    obtain ⟨_, ⟨f, hf, rfl⟩, hm⟩ := h.2 _ (hn.image p)
      (directed_image_spec (continuous_apply 0) hd) _ (lub_pi.mp hs 0) hu
    exact ⟨f, hf, hm⟩
  exact ho.preimage (show Continuous (fun x : X ↦ fun _ : ℕ ↦ x) from
    continuous_pi fun _ ↦ continuous_id)

/-- The Scott topology on a countable power forces the Scott topology on its factor. -/
theorem scott_of_countablePower (h : ScottTopologySpace (ℕ → X)) :
    ScottTopologySpace X where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨fun (ho : IsOpen U) ↦ ⟨IsOpen.isSaturated ho, ?_⟩, open_of_scott_power⟩
    intro D hn hd s hs hu
    let c : X → ℕ → X := fun x _ ↦ x
    have hcs : Continuous c := continuous_pi fun _ ↦ continuous_id
    have ha : IsSpecLUB (c '' D) (c s) := by
      apply lub_pi.mpr
      intro i
      rw [image_image, show (fun x ↦ c x i) = id from rfl, image_id]
      exact hs
    have hU := (h.isOpen_iff_isScottOpenSpec _).mp (ho.preimage (continuous_apply (0 : ℕ)))
    obtain ⟨_, ⟨x, hx, rfl⟩, hxu⟩ := hU.2 _ (hn.image c) (directed_image_spec hcs hd) _ ha hu
    exact ⟨x, hx, hxu⟩

/-- A Scott countable power has an ultraconnected factor. Distinct modifications of a
constant sequence would otherwise generate disjoint principal lower sets whose union
is Scott closed but misses its limit. -/
theorem ultraconnected_of_scott_countablePower (h : ScottTopologySpace (ℕ → X)) :
    UltraconnectedSpace X := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro a b
  by_contra hab
  let f : ℕ → X := fun _ ↦ a
  let g (n : ℕ) := Function.update f n b
  have disj {x : ℕ → X} {m n : ℕ} (hm : SpecLE x (g m)) (hn : SpecLE x (g n)) :
      m = n := by
    by_contra hne
    apply hab
    refine ⟨x n, specLE_iff_specializes.mp ?_, specLE_iff_specializes.mp ?_⟩
    · simpa [g, f, Ne.symm hne] using le_pi.mp hm n
    simpa [g] using le_pi.mp hn n
  let U := {x | ¬∃ n, SpecLE x (g n)}
  have ho : IsOpen U := by
    apply (h.isOpen_iff_isScottOpenSpec _).mpr
    refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
    · rintro x hx y hxy ⟨n, hn⟩
      exact hx ⟨n, hxy.trans hn⟩
    intro D hn hd s hs hu
    by_contra hbad
    have inside (x) (hx : x ∈ D) : ∃ n, SpecLE x (g n) :=
      by_contra fun h' ↦ hbad ⟨x, hx, h'⟩
    obtain ⟨x, hx⟩ := hn
    obtain ⟨n, hxn⟩ := inside x hx
    refine hu ⟨n, hs.2 _ fun y hy ↦ ?_⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    obtain ⟨m, hm⟩ := inside z hz
    rw [disj hxn (hxz.trans hm)]
    exact hyz.trans hm
  have hf : f ∈ U := by
    rintro ⟨n, hn⟩
    apply hab
    exact ⟨a, specializes_refl _, specLE_iff_specializes.mp (by simpa [g, f] using le_pi.mp hn n)⟩
  obtain ⟨n, hn⟩ := fresh ho hf
  exact hn b ⟨n, specLE_refl _⟩


private theorem sat_pi {x y : ℕ → X} :
    x ∈ saturation {y} ↔ ∀ i, x i ∈ saturation {y i} := by
  simp only [saturation_singleton_eq, mem_ofPred_eq, le_pi]

private theorem principal_box [CompactSpace X] [UltraconnectedSpace X] (strong : Prop)
    (hh : ∀ V : Set X, IsOpen V → ∀ a ∈ V, ∃ b ∈ V, a ∈ interior (saturation {b}) ∧
      (strong → IsOpen (saturation {b}))) (U : Set (ℕ → X)) (ho : IsOpen U) (x : ℕ → X)
    (hx : x ∈ U) : ∃ y ∈ U, x ∈ interior (saturation {y}) ∧
      (strong → IsOpen (saturation {y})) := by
  have : Nonempty X := ⟨x 0⟩
  obtain ⟨b, hb⟩ := exists_forall_specializes_of_compactSpace_of_ultraconnectedSpace (X := X)
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hx
  choose a ha ha' ha'' using fun i hi ↦ hh _ (hv i hi).1 _ (hv i hi).2
  let y : ℕ → X := fun i ↦ if hi : i ∈ I then a i hi else b
  have he : saturation {y} = (I : Set ℕ).pi (fun i ↦ saturation {y i}) := by
    ext z
    rw [sat_pi]
    refine ⟨fun h i _ ↦ h i, fun h i ↦ ?_⟩
    by_cases hi : i ∈ I
    · exact h i hi
    simpa [y, hi, saturation_singleton_eq] using specLE_iff_specializes.mpr (hb (z i))
  refine ⟨y, hsub fun i hi ↦ ?_, ?_, ?_⟩
  · simpa [y, show i ∈ I from hi] using ha i hi
  · rw [he]
    let W := fun i ↦ interior (saturation {y i})
    have hw := isOpen_set_pi (s := W) I.finite_toSet (fun _ _ ↦ isOpen_interior)
    have hs : (I : Set ℕ).pi W ⊆ (I : Set ℕ).pi (fun i ↦ saturation {y i}) :=
      fun _ hz i hi ↦ interior_subset (hz i hi)
    apply interior_maximal hs hw
    intro i hi
    simpa [W, y, show i ∈ I from hi] using ha' i hi
  · intro h
    rw [he]
    exact isOpen_set_pi I.finite_toSet fun i hi ↦ by
      simpa [y, show i ∈ I from hi] using ha'' i hi h

private theorem least_of_cPower (h : CSpace (ℕ → X)) [Nonempty X] :
    ∃ b : X, ∀ x : X, x ⤳ b := by
  obtain ⟨y, -, hy⟩ := h.exists_mem_interior_saturation univ isOpen_univ
    (fun _ ↦ Classical.arbitrary X) trivial
  obtain ⟨n, hn⟩ := fresh isOpen_interior hy
  refine ⟨y n, fun x ↦ ?_⟩
  have hh := sat_pi.mp (interior_subset (hn x)) n
  simpa [saturation_singleton_eq, specLE_iff_specializes] using hh

private theorem compact_ultra_of_cPower (h : CSpace (ℕ → X)) :
    CompactSpace X ∧ UltraconnectedSpace X := by
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨inferInstance, ultraconnectedSpace_iff_exists_specializes.mpr
      fun x ↦ isEmptyElim x⟩
  | inr hn =>
    obtain ⟨b, hb⟩ := least_of_cPower h
    have he : saturation {b} = univ :=
      eq_univ_of_forall fun x ↦ mem_saturation_iff.mpr ⟨b, rfl, specLE_iff_specializes.mpr (hb x)⟩
    exact ⟨⟨he ▸ IsCompact.saturation (isCompact_singleton (x := b))⟩,
      ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ⟨b, hb x, hb y⟩⟩

private theorem proj_sat (y : ℕ → X) :
    (fun x : ℕ → X ↦ x 0) '' saturation {y} = saturation {y 0} := by
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    exact sat_pi.mp hx 0
  intro z hz
  refine ⟨Function.update y 0 z, sat_pi.mpr fun i ↦ ?_, by simp⟩
  by_cases hi : i = 0
  · subst i; simpa using hz
  simpa [hi] using mem_saturation_singleton (y i)

/-- Countable powers with a base of open principal upper sets. -/
theorem bSpace_countablePower_iff :
    BSpace (ℕ → X) ↔ BSpace X ∧ CompactSpace X ∧ UltraconnectedSpace X := by
  constructor
  · intro h
    refine ⟨⟨fun U ho x hx ↦ ?_⟩, compact_ultra_of_cPower cSpace_of_bSpace⟩
    obtain ⟨y, hy, hy', hh⟩ := h.exists_open_saturation _
      (ho.preimage (continuous_apply (0 : ℕ))) (fun _ ↦ x) hx
    refine ⟨y 0, hy, ?_, sat_pi.mp hh 0⟩
    rw [← proj_sat]
    exact isOpenMap_eval 0 _ hy'
  rintro ⟨h, _, _⟩
  refine ⟨fun U ho x hx ↦ ?_⟩
  have hh (V : Set X) (hv : IsOpen V) (a : X) (ha : a ∈ V) :
      ∃ b ∈ V, a ∈ interior (saturation {b}) ∧ (True → IsOpen (saturation {b})) := by
    obtain ⟨b, hb, hb', hm⟩ := h.exists_open_saturation V hv a ha
    exact ⟨b, hb, hb'.interior_eq.symm ▸ hm, fun _ ↦ hb'⟩
  obtain ⟨y, hy, hy', hyo⟩ := principal_box True hh U ho x hx
  exact ⟨y, hy, hyo trivial, interior_subset hy'⟩

/-- Countable powers with a neighbourhood base of principal upper sets. -/
theorem cSpace_countablePower_iff :
    CSpace (ℕ → X) ↔ CSpace X ∧ CompactSpace X ∧ UltraconnectedSpace X := by
  constructor
  · intro h
    refine ⟨⟨fun U ho x hx ↦ ?_⟩, compact_ultra_of_cPower h⟩
    obtain ⟨y, hy, hy'⟩ := h.exists_mem_interior_saturation _
      (ho.preimage (continuous_apply (0 : ℕ))) (fun _ ↦ x) hx
    refine ⟨y 0, hy, ?_⟩
    rw [← proj_sat, mem_interior_iff_mem_nhds]
    exact (isOpenMap_eval 0).image_mem_nhds (mem_interior_iff_mem_nhds.mp hy')
  rintro ⟨h, _, _⟩
  refine ⟨fun U ho x hx ↦ ?_⟩
  have hh (V : Set X) (hv : IsOpen V) (a : X) (ha : a ∈ V) :
      ∃ b ∈ V, a ∈ interior (saturation {b}) ∧ (False → IsOpen (saturation {b})) := by
    obtain ⟨b, hb, hm⟩ := h.exists_mem_interior_saturation V hv a ha
    exact ⟨b, hb, hm, False.elim⟩
  obtain ⟨y, hy, hy', -⟩ := principal_box False hh U ho x hx
  exact ⟨y, hy, hy'⟩


/-- A product of indiscrete factors is indiscrete. -/
theorem indiscrete_countablePower (h : IndiscreteTopology X) : IndiscreteTopology (ℕ → X) :=
  indiscrete_iff_forall_inseparable.mpr fun _ _ ↦
    (specializes_pi.mpr fun _ ↦ (Inseparable.all _ _).specializes).antisymm
      (specializes_pi.mpr fun _ ↦ (Inseparable.all _ _).specializes)

private theorem indiscrete_of_shift
    (h : ∀ U : Set X, IsOpen U → ∀ a ∈ U, ∀ b : X, b ∈ U) : IndiscreteTopology X :=
  indiscrete_iff_forall_inseparable.mpr fun x y ↦
    (specLE_iff_specializes.mp (specLE_iff_forall_isOpen.mpr fun U ho hy ↦ h U ho y hy x)).antisymm
      (specLE_iff_specializes.mp (specLE_iff_forall_isOpen.mpr fun U ho hx ↦ h U ho x hx y))

/-- A countable power which is a P-space has an indiscrete factor. -/
theorem indiscrete_of_pSpace_countablePower (h : PSpace (ℕ → X)) : IndiscreteTopology X := by
  apply indiscrete_of_shift
  intro U ho a ha b
  let V (n : ℕ) := {f : ℕ → X | f n ∈ U}
  have hv : IsOpen (⋂ n, V n) := PSpace.isOpen_iInter V fun n ↦ ho.preimage (continuous_apply n)
  obtain ⟨n, hn⟩ := fresh (x := fun _ ↦ a) hv (mem_iInter.mpr fun _ ↦ ha)
  simpa [V] using mem_iInter.mp (hn b) n

/-- A Noetherian countable power has an indiscrete factor. -/
theorem indiscrete_of_noetherian_countablePower (h : NoetherianSpace (ℕ → X)) :
    IndiscreteTopology X := by
  apply indiscrete_of_shift
  intro U ho a ha b
  let V (n : ℕ) := {f : ℕ → X | f n ∈ U}
  obtain ⟨I, hi⟩ := (NoetherianSpace.isCompact (⋃ n, V n)).elim_finite_subcover V
    (fun n ↦ ho.preimage (continuous_apply n)) Subset.rfl
  obtain ⟨n, hn⟩ := I.finite_toSet.exists_notMem
  let f := Function.update (fun _ : ℕ ↦ b) n a
  have hf : f ∈ V n := by simpa [V, f] using ha
  obtain ⟨i, him, hfi⟩ := mem_iUnion₂.mp (hi (mem_iUnion.mpr ⟨n, hf⟩))
  have hne : i ≠ n := by rintro rfl; exact hn him
  simpa [V, f, hne] using hfi


private theorem mixed_cylinders {f : X → Y} {a b : X} {U V : Set Y}
    (hu : IsOpen U) (hv : IsOpen V) (ha : f a ∈ U) (hb : f b ∈ V) (hd : Disjoint U V) :
    ∃ A B : Set (ℕ → Y), IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧
      (fun _ : ℕ ↦ a) ∈ closure ((fun x : ℕ → X ↦ f ∘ x) ⁻¹' A) ∧
      (fun _ : ℕ ↦ a) ∈ closure ((fun x : ℕ → X ↦ f ∘ x) ⁻¹' B) := by
  let S (W : Set Y) := ⋃ n : ℕ, ((Finset.range n : Set ℕ).pi fun _ ↦ U) ∩
    {z : ℕ → Y | z n ∈ V} ∩ {z : ℕ → Y | z (n+1) ∈ W}
  have hopen (W) (hw : IsOpen W) : IsOpen (S W) :=
    isOpen_iUnion fun n ↦ ((isOpen_set_pi (Finset.range n).finite_toSet fun _ _ ↦ hu).inter
      (hv.preimage (continuous_apply n))).inter (hw.preimage (continuous_apply (n+1)))
  have hcl (c : X) (W : Set Y) (hc : f c ∈ W) :
      (fun _ : ℕ ↦ a) ∈ closure ((fun x : ℕ → X ↦ f ∘ x) ⁻¹' S W) := by
    apply mem_closure_iff.mpr
    intro O ho hmem
    obtain ⟨I, T, ht, hsub⟩ := isOpen_pi_iff.mp ho _ hmem
    let n := I.sup id + 1
    let z (i : ℕ) := if i < n then a else if i = n then b else c
    refine ⟨z, hsub fun i hi ↦ ?_, mem_iUnion.mpr ⟨n, ⟨?_, ?_⟩, ?_⟩⟩
    · have hlt : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
      simpa [z, hlt] using (ht i hi).2
    · intro i hi
      simpa [z, Finset.mem_range.mp hi] using ha
    · simpa [z] using hb
    · simpa [z] using hc
  refine ⟨S U, S V, hopen U hu, hopen V hv, disjoint_left.mpr ?_, hcl a U ha, hcl b V hb⟩
  intro z h₁ h₂
  obtain ⟨m, ⟨hm, hm'⟩, hmw⟩ := mem_iUnion.mp h₁
  obtain ⟨n, ⟨hn, hn'⟩, hnw⟩ := mem_iUnion.mp h₂
  rcases lt_trichotomy m n with h|rfl|h
  · exact disjoint_left.mp hd (hn m (Finset.mem_range.mpr h)) hm'
  · exact disjoint_left.mp hd hmw hnw
  exact disjoint_left.mp hd (hm n (Finset.mem_range.mpr h)) hn'

/-- Extremal disconnectedness of a countable power is equivalent to hyperconnectedness
of the factor. -/
theorem extremallyDisconnected_countablePower_iff :
    ExtremallyDisconnected (ℕ → X) ↔ PreirreducibleSpace X := by
  refine ⟨fun h ↦ ⟨?_⟩, fun hx ↦ @extremallyDisconnected_of_preirreducibleSpace _ _
    (preirreducibleSpace_pi_nat_iff.mpr hx)⟩
  rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
  by_contra hn
  have hd : Disjoint U V := disjoint_left.mpr fun z hz hz' ↦ hn ⟨z, trivial, hz, hz'⟩
  obtain ⟨A, B, ha, hb, hd', hA, hB⟩ := mixed_cylinders (f := id) (a := x) (b := y)
    hu hv hx hy hd
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd' ha hb)
    hA hB

private theorem pullback_cozero {f : X → ℝ} (hf : Continuous f) {A : Set (ℕ → ℝ)}
    (ha : IsOpen A) : ∃ g : C((ℕ → X), ℝ), {x | g x ≠ 0} = (fun x ↦ f ∘ x) ⁻¹' A := by
  rcases Aᶜ.eq_empty_or_nonempty with he | hn
  · refine ⟨⟨fun _ ↦ 1, continuous_const⟩, ?_⟩
    simp [compl_empty_iff.mp he]
  have h : Continuous (fun x : ℕ → X ↦ f ∘ x) :=
    continuous_pi fun i ↦ hf.comp (continuous_apply i)
  let : MetricSpace (ℕ → ℝ) := metrizableSpaceMetric (ℕ → ℝ)
  refine ⟨⟨_, (Metric.continuous_infDist_pt Aᶜ).comp h⟩, ?_⟩
  ext x
  change Metric.infDist (f ∘ x) Aᶜ ≠ 0 ↔ f ∘ x ∈ A
  rw [Ne, ← ha.isClosed_compl.mem_iff_infDist_zero hn, mem_compl_iff, not_not]

/-- The F-space condition on the power forces every continuous real function on the
factor to be constant. -/
theorem stronglyConnected_of_fSpace_countablePower (h : FSpace (ℕ → X)) :
    StronglyConnectedSpace X where
  apply_eq_apply f x y := by
    by_contra hne
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hne
    obtain ⟨A, B, ha, hb, hd', hA, hB⟩ := mixed_cylinders hu hv hx hy hd
    obtain ⟨u, hu'⟩ := pullback_cozero f.continuous ha
    obtain ⟨v, hv'⟩ := pullback_cozero f.continuous hb
    have := h.out u v
    rw [hu', hv'] at this
    exact disjoint_left.mp (this (hd'.preimage _)) hA hB


private theorem principal_basis [CSpace X] [FirstCountableTopology X] (x : X) :
    ∃ a : ℕ → X, (𝓝 x).HasAntitoneBasis fun n ↦ saturation {a n} := by
  have h : (𝓝 x).HasBasis (fun a : X ↦ x ∈ interior (saturation {a}))
      (fun a ↦ saturation {a}) := by
    constructor
    intro S
    refine ⟨fun hs ↦ ?_, fun ⟨a, ha, hsub⟩ ↦
      Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp ha) hsub⟩
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨a, ha, hh⟩ := CSpace.exists_mem_interior_saturation V ho x hx
    exact ⟨a, hh, fun _ hz ↦ hv (hz V ⟨ho, singleton_subset_iff.mpr ha⟩)⟩
  obtain ⟨a, -, ha⟩ := h.exists_antitone_subbasis
  exact ⟨a, ha⟩

private theorem finite_lower [UltraconnectedSpace X] (a : X) (f : ℕ → X) (n : ℕ) :
    ∃ b, SpecLE b a ∧ ∀ i < n, SpecLE b (f i) := by
  induction n with
  | zero => exact ⟨a, specLE_refl _, by simp⟩
  | succ n ih =>
    obtain ⟨b, hba, hb⟩ := ih
    obtain ⟨c, hc, hc'⟩ := UltraconnectedSpace.exists_specializes b (f n)
    have hcb := specLE_iff_specializes.mpr hc
    refine ⟨c, hcb.trans hba, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h|rfl
    · exact hcb.trans (hb i h)
    exact specLE_iff_specializes.mpr hc'

private theorem open_of_scott_cPower [CSpace X] [FirstCountableTopology X]
    [UltraconnectedSpace X] {U : Set (ℕ → X)} (h : IsScottOpenSpec U) : IsOpen U := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  choose a ha using fun i ↦ principal_basis (x i)
  have ha' (i n : ℕ) : saturation {a i n} ∈ 𝓝 (x i) :=
    (ha i).mem_iff.mpr ⟨n, Subset.rfl⟩
  by_contra hbad
  have misses (n : ℕ) : ∃ y ∉ U, ∀ i ≤ n, SpecLE (a i n) (y i) := by
    let W (i : ℕ) := interior (saturation {a i n})
    let O := (Finset.range (n+1) : Set ℕ).pi W
    have ho : IsOpen O := isOpen_set_pi (Finset.range _).finite_toSet fun _ _ ↦ isOpen_interior
    have hm : x ∈ O := fun i _ ↦ mem_interior_iff_mem_nhds.mpr (ha' i n)
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (show ¬ O ⊆ U from fun hh ↦
      hbad (Filter.mem_of_superset (ho.mem_nhds hm) hh))
    refine ⟨y, hy', fun i hi ↦ ?_⟩
    simpa [saturation_singleton_eq] using
      (interior_subset (hy i (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))) :
        y i ∈ saturation {a i n})
  choose y hy hy' using misses
  choose b hb hb' using fun i ↦ finite_lower (a i 0) (fun n ↦ y n i) i
  let z (n i : ℕ) := if i ≤ n then a i n else b i
  have hmono {n m} (hnm : n ≤ m) : SpecLE (z n) (z m) := by
    apply le_pi.mpr
    intro i
    have hm : ∀ k ≤ m, SpecLE (a i k) (a i m) := by
      intro k hk
      simpa [saturation_singleton_eq] using
        (ha i).antitone hk (mem_saturation_singleton (a i m))
    dsimp [z]
    split_ifs with h₁ h₂
    · exact hm n hnm
    · omega
    · exact (hb i).trans (hm 0 (Nat.zero_le _))
    exact specLE_refl _
  have hd : DirectedOn SpecLE (range z) := by
    rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
    exact ⟨_, mem_range_self (max n m), hmono (le_max_left _ _), hmono (le_max_right _ _)⟩
  have hl : IsSpecLUB (range z) x := by
    constructor
    · rintro _ ⟨n, rfl⟩
      apply le_pi.mpr
      intro i
      have ht (k) : SpecLE (a i k) (x i) := by
        simpa [saturation_singleton_eq] using mem_of_mem_nhds (ha' i k)
      dsimp [z]
      split
      · exact ht _
      exact (hb i).trans (ht _)
    intro u hu
    apply le_pi.mpr
    intro i
    apply specLE_iff_forall_isOpen.mpr
    intro V hv hm
    obtain ⟨n, hn⟩ := (ha i).mem_iff.mp (hv.mem_nhds hm)
    apply hn
    apply (ha i).antitone (le_max_left n i)
    simpa [z, le_max_right, saturation_singleton_eq] using
      le_pi.mp (hu _ (mem_range_self (max n i))) i
  obtain ⟨_, ⟨n, rfl⟩, hz⟩ := h.2 _ (range_nonempty _) hd _ hl hx
  apply hy n
  apply isSaturated_iff_forall_specLE.mp h.1 _ hz
  apply le_pi.mpr
  intro i
  dsimp [z]
  split
  · exact hy' n i ‹_›
  exact hb' i n (by omega)

private theorem isScottOpenSpec_power (h : ScottTopologySpace X)
    {U : Set (ℕ → X)} (ho : IsOpen U) : IsScottOpenSpec U := by
  refine ⟨IsOpen.isSaturated ho, ?_⟩
  intro D hn hd s hs hu
  have hc : s ∈ closure D := by
    apply closure_of_directed_pi hn hd
    intro i
    apply mem_closure_iff.mpr
    intro V hv hsi
    obtain ⟨x, hx, hx'⟩ := ((h.isOpen_iff_isScottOpenSpec V).mp hv).2 _
      (hn.image fun f ↦ f i) (directed_image_spec (continuous_apply i) hd) _
      (lub_pi.mp hs i) hsi
    exact ⟨x, hx', hx⟩
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hc U ho hu
  exact ⟨x, hx', hx⟩

/-- A diagonal approximation, generalizing Lucas Wiman's argument in TBE-OP-5126.
The factor need not have a least element. -/
theorem scott_countablePower_of_firstCountable_cSpace (h : ScottTopologySpace X)
    (_ : FirstCountableTopology X) (_ : CSpace X) (_ : UltraconnectedSpace X) :
    ScottTopologySpace (ℕ → X) where
  isOpen_iff_isScottOpenSpec _ := ⟨isScottOpenSpec_power h, open_of_scott_cPower⟩

omit [TopologicalSpace X] in
private theorem const_lub {D : Set X} (hn : D.Nonempty) (y : Y) :
    IsSpecLUB ((fun _ ↦ y) '' D) y := by
  obtain ⟨d, hd⟩ := hn
  refine ⟨?_, fun z hz ↦ hz _ ⟨d, hd, rfl⟩⟩
  rintro _ ⟨_, -, rfl⟩
  exact specLE_refl _

private theorem scott_update {U : Set (ℕ → X)} (h : IsScottOpenSpec U)
    (x : ℕ → X) (i : ℕ) : IsScottOpenSpec (Function.update x i ⁻¹' U) := by
  apply h.preimage_of_lub (Function.update x i) (continuous_const.update i continuous_id)
  intro D hn s hs
  apply lub_pi.mpr
  intro j
  rw [image_image]
  by_cases hj : j = i
  · subst j
    simpa using hs
  simpa [hj] using const_lub hn (x j)

private theorem scott_update_section [CoreCompactSpace X] [ScottTopologySpace X]
    {U : Set (ℕ → X)} (h : IsScottOpenSpec U) (i : ℕ) (V : Set X) :
    IsScottOpenSpec {x | WayBelowOpen V {a | Function.update x i a ∈ U}} := by
  apply isScottOpenSpec_wayBelow (R := fun a x ↦ Function.update x i a ∈ U) _ _ V
  · exact fun x ↦ scott_update h x i
  · intro a
    apply h.preimage_of_lub (fun x ↦ Function.update x i a)
      (continuous_id.update i continuous_const)
    intro D hn s hs
    apply lub_pi.mpr
    intro j
    rw [image_image]
    by_cases hj : j = i
    · subst j
      simpa using const_lub hn a
    simpa [hj] using lub_pi.mp hs j

private def pad (b : X) (n : ℕ) (x : ℕ → X) (i : ℕ) := if i < n then x i else b

private theorem open_pad [CoreCompactSpace X] [ScottTopologySpace X] (b : X) (n : ℕ)
    {U : Set (ℕ → X)} (h : IsScottOpenSpec U) : IsOpen (pad b n ⁻¹' U) := by
  induction n generalizing U with
  | zero =>
    have eq (x : ℕ → X) : pad b 0 x = fun _ ↦ b := by ext i; simp [pad]
    simp only [show pad b 0 = fun _ _ ↦ b from funext eq]
    by_cases he : (fun _ : ℕ ↦ b) ∈ U <;> simp [preimage, he]
  | succ n ih =>
    have he (x : ℕ → X) : pad b (n + 1) x = Function.update (pad b n x) n (x n) := by
      ext i
      by_cases hi : i = n
      · subst i; simp [pad]
      simp [pad, hi, le_iff_lt_or_eq]
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    let f : X → ℕ → X := Function.update (pad b n x) n
    have ho : IsOpen (f ⁻¹' U) := by
      apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
      exact scott_update h (pad b n x) n
    have hm : x n ∈ f ⁻¹' U := by
      change Function.update (pad b n x) n (x n) ∈ U
      rw [← he]
      exact hx
    obtain ⟨V, hv, hvx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho _ hm
    have hA := ih (scott_update_section h n V)
    refine Filter.mem_of_superset (Filter.inter_mem (hA.mem_nhds hw)
      ((hv.preimage (continuous_apply n)).mem_nhds hvx)) ?_
    intro y hy
    rw [mem_preimage, he]
    exact hy.1.1 hy.2

/-- Finite truncations witness Scott openness in a countable power of a compact,
ultraconnected, core-compact Scott space. -/
theorem scott_countablePower_of_coreCompact (h : ScottTopologySpace X)
    (_ : CoreCompactSpace X) (_ : CompactSpace X) (_ : UltraconnectedSpace X) :
    ScottTopologySpace (ℕ → X) where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨isScottOpenSpec_power h, fun hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_⟩
    have : Nonempty X := ⟨x 0⟩
    obtain ⟨b, hb⟩ := exists_forall_specializes_of_compactSpace_of_ultraconnectedSpace (X := X)
    let z (n : ℕ) := pad b n x
    have hmono {m n} (hmn : m ≤ n) : SpecLE (z m) (z n) := by
      apply le_pi.mpr
      intro i
      dsimp [z, pad]
      split_ifs
      · exact specLE_refl _
      · omega
      · exact specLE_iff_specializes.mpr (hb _)
      exact specLE_refl _
    have hd : DirectedOn SpecLE (range z) := by
      rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
      exact ⟨_, mem_range_self (max n m), hmono (le_max_left _ _), hmono (le_max_right _ _)⟩
    have hl (n) (y : ℕ → X) : SpecLE (pad b n y) y := by
      apply le_pi.mpr
      intro i
      unfold pad
      split
      · exact specLE_refl _
      exact specLE_iff_specializes.mpr (hb _)
    have hs : IsSpecLUB (range z) x := by
      refine ⟨?_, fun u hub ↦ le_pi.mpr fun i ↦ ?_⟩
      · rintro _ ⟨n, rfl⟩
        exact hl n x
      simpa [z, pad] using le_pi.mp (hub _ (mem_range_self (i+1))) i
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hu.2 _ (range_nonempty _) hd _ hs hx
    exact Filter.mem_of_superset ((open_pad b n hu).mem_nhds hn)
      fun y hy ↦ isSaturated_iff_forall_specLE.mp hu.1 _ hy _ (hl n y)

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Operators.HedgehogCone
section _Consolidated_006

/-!
# The hedgehog (metric-style) cone over a topological space

Given a topological space `Y`, the *hedgehog cone* `HedgehogCone Y` has underlying set
`Option (Y × Set.Ioc (0 : ℝ) 1)`, with `none` as the apex and `some (y, t)` as the point at height
`t ∈ (0, 1]` on the ray over `y`. A set `U` is open iff its preimage in `Y × (0, 1]` is open and,
whenever `none ∈ U`, there exists `ε > 0` such that `some (y, t) ∈ U` for all `y : Y` and
`t < ε`.

Unlike the quotient cone, this topology has a countable neighborhood base at the apex and preserves
`T35Space`, `RealcompactSpace`, and `SubmetrizableSpace`, while embedding `Y` as the closed slice
`Y × {1}` and having the `FixedPointProperty` whenever `Y` is totally disconnected.

## Main statements

* `TopologyByExample.HedgehogCone.isClosedEmbedding_slice`: `y ↦ ray y t₀` is a closed
  embedding of `Y` into `HedgehogCone Y`.
* `TopologyByExample.HedgehogCone.fixedPointProperty`: if `Y` is totally disconnected, then
  `HedgehogCone Y` has the fixed-point property.
* `TopologyByExample.HedgehogCone.t35Space`: if `Y` is `T₃.₅`, then `HedgehogCone Y` is `T₃.₅`.
* `TopologyByExample.HedgehogCone.realcompactSpace`: if `Y` is `T₃.₅` and realcompact, then
  `HedgehogCone Y` is realcompact.
* `TopologyByExample.HedgehogCone.submetrizableSpace`: if `Y` is submetrizable, then
  `HedgehogCone Y` is submetrizable.
* `TopologyByExample.HedgehogCone.not_pseudocompactSpace`: if `Y` admits a continuous real-valued
  function that is not bounded above, then `HedgehogCone Y` is not pseudocompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The hedgehog cone over a topological space `Y`: an apex `apex` together with rays
`ray y t` for `y : Y` and `t ∈ (0, 1]`. -/
inductive HedgehogCone (Y : Type*) : Type _
  | apex : HedgehogCone Y
  | ray : Y → Set.Ioc (0 : ℝ) 1 → HedgehogCone Y

namespace HedgehogCone

variable {Y : Type*}

/-- Embed `Y × (0, 1]` into `HedgehogCone Y`. -/
def ofProd (p : Y × Set.Ioc (0 : ℝ) 1) : HedgehogCone Y := ray p.1 p.2

theorem ofProd_injective :
    Function.Injective (ofProd : Y × Set.Ioc (0 : ℝ) 1 → HedgehogCone Y) := by
  rintro ⟨y₁, t₁⟩ ⟨y₂, t₂⟩ h
  cases h
  rfl

/-- The height function `HedgehogCone Y → ℝ`, sending `apex` to `0` and `ray y t` to `t`. -/
def height : HedgehogCone Y → ℝ
  | apex => 0
  | ray _ t => (t : ℝ)

@[simp] theorem height_apex : height (apex : HedgehogCone Y) = 0 := rfl

@[simp] theorem height_ray (y : Y) (t : Set.Ioc (0 : ℝ) 1) : height (ray y t) = (t : ℝ) := rfl

@[simp] theorem height_ofProd (p : Y × Set.Ioc (0 : ℝ) 1) : height (ofProd p) = (p.2 : ℝ) := rfl

theorem height_nonneg (x : HedgehogCone Y) : 0 ≤ height x := by
  cases x with
  | apex => exact le_rfl
  | ray _ t => exact t.property.1.le

theorem height_le_one (x : HedgehogCone Y) : height x ≤ 1 := by
  cases x with
  | apex => exact zero_le_one
  | ray _ t => exact t.property.2

theorem height_eq_zero_iff {x : HedgehogCone Y} : height x = 0 ↔ x = apex := by
  cases x with
  | apex => simp
  | ray _ t =>
    simp only [height_ray, reduceCtorEq, iff_false]
    exact ne_of_gt t.property.1

instance : Nonempty (HedgehogCone Y) := ⟨apex⟩

/-- The ray map `Icc 0 1 → HedgehogCone Y` over a fixed `y : Y`. -/
noncomputable def rayMap (y : Y) (t : Set.Icc (0 : ℝ) 1) : HedgehogCone Y :=
  if h : 0 < (t : ℝ) then ray y ⟨t, h, t.property.2⟩ else apex

theorem rayMap_zero (y : Y) : rayMap y ⟨0, le_rfl, zero_le_one⟩ = apex := by
  simp [rayMap]

theorem rayMap_of_pos (y : Y) {t : Set.Icc (0 : ℝ) 1} (ht : 0 < (t : ℝ)) :
    rayMap y t = ray y ⟨t, ht, t.property.2⟩ := by
  simp [rayMap, ht]

@[simp] theorem height_rayMap (y : Y) (t : Set.Icc (0 : ℝ) 1) : height (rayMap y t) = (t : ℝ) := by
  by_cases h : 0 < (t : ℝ)
  · simp [rayMap, h]
  · have h0 : (t : ℝ) = 0 := le_antisymm (not_lt.mp h) t.property.1
    simp [rayMap, h0]

section Topology

variable [TopologicalSpace Y]

/-- The hedgehog-cone topology on `HedgehogCone Y`. -/
instance instTopologicalSpace : TopologicalSpace (HedgehogCone Y) where
  IsOpen U :=
    IsOpen (ofProd ⁻¹' U : Set (Y × Set.Ioc (0 : ℝ) 1)) ∧
      (apex ∈ U → ∃ ε : ℝ, 0 < ε ∧ ∀ (y : Y) (t : Set.Ioc (0 : ℝ) 1), (t : ℝ) < ε → ray y t ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨1, one_pos, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun ⟨hU0, hV0⟩ ↦ ?_⟩
    obtain ⟨ε₁, hε₁, h1⟩ := hU.2 hU0
    obtain ⟨ε₂, hε₂, h2⟩ := hV.2 hV0
    exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun y t ht ↦
      ⟨h1 y t (lt_of_lt_of_le ht (min_le_left _ _)),
       h2 y t (lt_of_lt_of_le ht (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h0 ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hUS, hU0⟩ := mem_sUnion.mp h0
      obtain ⟨ε, hε, h1⟩ := (hS U hUS).2 hU0
      exact ⟨ε, hε, fun y t ht ↦ mem_sUnion.mpr ⟨U, hUS, h1 y t ht⟩⟩

theorem isOpen_iff {U : Set (HedgehogCone Y)} :
    IsOpen U ↔
      IsOpen (ofProd ⁻¹' U : Set (Y × Set.Ioc (0 : ℝ) 1)) ∧
        (apex ∈ U → ∃ ε : ℝ, 0 < ε ∧ ∀ (y : Y) (t : Set.Ioc (0 : ℝ) 1),
          (t : ℝ) < ε → ray y t ∈ U) := Iff.rfl

theorem continuous_ofProd : Continuous (ofProd : Y × Set.Ioc (0 : ℝ) 1 → HedgehogCone Y) :=
  continuous_def.mpr fun _ hU ↦ hU.1

theorem isOpen_image_ofProd {V : Set (Y × Set.Ioc (0 : ℝ) 1)} (hV : IsOpen V) :
    IsOpen (ofProd '' V : Set (HedgehogCone Y)) := by
  rw [isOpen_iff]
  refine ⟨?_, fun h ↦ ?_⟩
  · rwa [preimage_image_eq _ ofProd_injective]
  · obtain ⟨_, _, hne⟩ := h
    cases hne

theorem isOpenEmbedding_ofProd :
    IsOpenEmbedding (ofProd : Y × Set.Ioc (0 : ℝ) 1 → HedgehogCone Y) :=
  .of_continuous_injective_isOpenMap continuous_ofProd ofProd_injective
    fun _ hV ↦ isOpen_image_ofProd hV

theorem continuous_height : Continuous (height : HedgehogCone Y → ℝ) := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff]
  refine ⟨?_, fun h0 ↦ ?_⟩
  · exact (continuous_subtypeVal.comp continuous_snd).isOpen_preimage U hU
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 h0
    refine ⟨ε, hε, fun y t ht ↦ hball ?_⟩
    simp [Metric.mem_ball, abs_of_pos t.property.1, ht]

/-- A function `f : HedgehogCone Y → Z` is continuous if it is continuous on `Y × (0, 1]` and
locally constant on a neighborhood `{height < ε}` of `apex`. -/
theorem continuous_of_const_near_apex {Z : Type*} [TopologicalSpace Z]
    {f : HedgehogCone Y → Z} (hf : Continuous (f ∘ ofProd))
    {ε : ℝ} (hε : 0 < ε) (hconst : ∀ (y : Y) (t : Set.Ioc (0 : ℝ) 1),
      (t : ℝ) < ε → f (ray y t) = f apex) : Continuous f := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff]
  refine ⟨hf.isOpen_preimage U hU, fun h0 ↦ ⟨ε, hε, fun y t ht ↦ ?_⟩⟩
  change f (ray y t) ∈ U
  rw [hconst y t ht]
  exact h0

/-- The horizontal slice `y ↦ ray y t₀` at height `t₀ ∈ (0, 1]`. -/
def slice (t₀ : Set.Ioc (0 : ℝ) 1) (y : Y) : HedgehogCone Y := ray y t₀

theorem isClosedEmbedding_slice (t₀ : Set.Ioc (0 : ℝ) 1) :
    IsClosedEmbedding (slice t₀ : Y → HedgehogCone Y) := by
  have hemb : IsEmbedding (slice t₀ : Y → HedgehogCone Y) := by
    refine ⟨⟨?_⟩, fun y₁ y₂ h ↦ (ray.inj h).1⟩
    ext U
    rw [isOpen_induced_iff]
    constructor
    · intro hU
      refine ⟨ofProd '' (U ×ˢ Set.univ), isOpen_image_ofProd (hU.prod isOpen_univ), ?_⟩
      ext y
      simp only [mem_preimage, mem_image, mem_prod, mem_univ, and_true, slice, ofProd]
      exact ⟨fun ⟨⟨y', _⟩, hy', heq⟩ ↦ (ray.inj heq).1 ▸ hy', fun hy ↦ ⟨(y, t₀), hy, rfl⟩⟩
    · rintro ⟨V, hV, rfl⟩
      exact hV.1.preimage (continuous_id.prodMk continuous_const)
  refine ⟨hemb, ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨(t₀ : ℝ), t₀.property.1, fun y t ht hmem ↦ ?_⟩⟩
  · have hpre : (ofProd : Y × Set.Ioc (0 : ℝ) 1 → HedgehogCone Y) ⁻¹'
        (range (slice t₀ : Y → HedgehogCone Y))ᶜ =
        ((Set.univ : Set Y) ×ˢ ({t₀}ᶜ : Set (Set.Ioc (0 : ℝ) 1))) := by
      ext ⟨y, t⟩
      constructor
      · intro h
        refine ⟨trivial, fun ht ↦ h ⟨y, ?_⟩⟩
        have ht' : t = t₀ := ht
        change ray y t₀ = ray y t
        rw [ht']
      · rintro ⟨_, ht⟩ ⟨y', hy'⟩
        exact ht (ray.inj hy').2.symm
    rw [hpre]
    exact isOpen_univ.prod isClosed_singleton.isOpen_compl
  · obtain ⟨_, hy'⟩ := hmem
    have : t = t₀ := (ray.inj hy').2.symm
    exact (ne_of_lt ht) (congrArg Subtype.val this)

theorem continuous_rayMap (y : Y) : Continuous (rayMap y) := by
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : 0 < (t : ℝ)
  · rw [ContinuousAt, tendsto_nhds]
    intro U hU hmem
    rw [rayMap_of_pos y ht] at hmem
    have hopen : IsOpen {s : Set.Ioc (0 : ℝ) 1 | ray y s ∈ U} :=
      hU.1.preimage (continuous_const.prodMk continuous_id)
    obtain ⟨W, hWo, hW⟩ := isOpen_induced_iff.mp hopen
    have hV : IsOpen {s : Set.Icc (0 : ℝ) 1 |
        ∃ h : 0 < (s : ℝ), ray y ⟨s, h, s.property.2⟩ ∈ U} := by
      have heq : {s : Set.Icc (0 : ℝ) 1 |
          ∃ h : 0 < (s : ℝ), ray y ⟨s, h, s.property.2⟩ ∈ U} =
          (Subtype.val ⁻¹' (W ∩ Set.Ioi (0 : ℝ))) := by
        ext s
        simp only [mem_ofPred_eq, mem_preimage, mem_inter_iff, mem_Ioi]
        constructor
        · rintro ⟨hs, hray⟩
          have hmem' : (⟨(s : ℝ), hs, s.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ Subtype.val ⁻¹' W := by
            rw [hW]; exact hray
          exact ⟨hmem', hs⟩
        · rintro ⟨hsW, hs⟩
          refine ⟨hs, ?_⟩
          have hmem' : (⟨(s : ℝ), hs, s.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ Subtype.val ⁻¹' W := hsW
          rwa [hW] at hmem'
      rw [heq]
      exact (hWo.inter isOpen_Ioi).preimage continuous_subtypeVal
    filter_upwards [hV.mem_nhds ⟨ht, hmem⟩] with s ⟨hs, hray⟩
    change rayMap y s ∈ U
    rwa [rayMap_of_pos y hs]
  · have ht0 : (t : ℝ) = 0 := le_antisymm (not_lt.mp ht) t.property.1
    rw [ContinuousAt, tendsto_nhds]
    intro U hU hmem
    have hapex : apex ∈ U := by
      simpa [rayMap, ht] using hmem
    obtain ⟨ε, hε, hball⟩ := hU.2 hapex
    have hV : IsOpen {s : Set.Icc (0 : ℝ) 1 | (s : ℝ) < ε} :=
      isOpen_Iio.preimage continuous_subtypeVal
    have htV : t ∈ {s : Set.Icc (0 : ℝ) 1 | (s : ℝ) < ε} := by
      change (t : ℝ) < ε
      rw [ht0]
      exact hε
    filter_upwards [hV.mem_nhds htV] with s hs
    change rayMap y s ∈ U
    by_cases hspos : 0 < (s : ℝ)
    · rw [rayMap_of_pos y hspos]
      exact hball y ⟨s, hspos, s.property.2⟩ hs
    · simp [rayMap, hspos, hapex]

/-! ### Fixed-point property -/

/-- If `Y` is totally disconnected, then `HedgehogCone Y` has the fixed-point property. -/
theorem fixedPointProperty [TotallyDisconnectedSpace Y] :
    FixedPointProperty (HedgehogCone Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  cases h0 : f apex with
  | apex => exact ⟨apex, h0⟩
  | ray y₀ t₀ =>
    let g : Set.Icc (0 : ℝ) 1 → HedgehogCone Y := f ∘ rayMap y₀
    have hg : Continuous g := hf.comp (continuous_rayMap y₀)
    let h : Set.Icc (0 : ℝ) 1 → ℝ := fun t ↦ height (g t) - (t : ℝ)
    have hh : Continuous h := (continuous_height.comp hg).sub continuous_subtypeVal
    have hzero : h ⟨0, le_rfl, zero_le_one⟩ = (t₀ : ℝ) := by
      change height (f (rayMap y₀ ⟨0, le_rfl, zero_le_one⟩)) - 0 = (t₀ : ℝ)
      rw [rayMap_zero, h0, height_ray, sub_zero]
    by_cases hall : ∀ t : Set.Icc (0 : ℝ) 1, g t ≠ apex
    · have hgt : ∀ t : Set.Icc (0 : ℝ) 1, ∃ p : Y × Set.Ioc (0 : ℝ) 1, g t = ofProd p := by
        intro t
        cases ht : g t with
        | apex => exact absurd ht (hall t)
        | ray y s => exact ⟨(y, s), rfl⟩
      choose q hq using hgt
      have hq_cont : Continuous q := by
        rw [isOpenEmbedding_ofProd.isEmbedding.continuous_iff]
        have : ofProd ∘ q = g := funext fun t ↦ (hq t).symm
        rwa [this]
      have hq1_const : ∀ t : Set.Icc (0 : ℝ) 1, (q t).1 = y₀ := by
        have hconn : IsPreconnected (Set.univ : Set (Set.Icc (0 : ℝ) 1)) := isPreconnected_univ
        have hsub : ((Prod.fst ∘ q) '' Set.univ).Subsingleton :=
          TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := Y) _ (subset_univ _)
            (hconn.image _ (continuous_fst.comp hq_cont).continuousOn)
        intro t
        have h0' : (q ⟨0, le_rfl, zero_le_one⟩).1 = y₀ := by
          have hq0 : ofProd (q ⟨0, le_rfl, zero_le_one⟩) = ofProd (y₀, t₀) := by
            rw [← hq]
            change f (rayMap y₀ ⟨0, le_rfl, zero_le_one⟩) = ray y₀ t₀
            rw [rayMap_zero, h0]
          exact congrArg Prod.fst (ofProd_injective hq0)
        rw [← h0']
        exact hsub ⟨t, trivial, rfl⟩ ⟨⟨0, le_rfl, zero_le_one⟩, trivial, rfl⟩
      let hR : ℝ → ℝ := fun x ↦ h ⟨max 0 (min 1 x), le_max_left _ _,
        max_le zero_le_one (min_le_left _ _)⟩
      have hhR : Continuous hR := hh.comp
        (Continuous.subtype_mk (continuous_const.max (continuous_const.min continuous_id)) _)
      have hR0 : hR 0 = (t₀ : ℝ) := by
        have hpt : (⟨max 0 (min 1 (0 : ℝ)), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩ : Set.Icc (0 : ℝ) 1) =
            ⟨0, le_rfl, zero_le_one⟩ := Subtype.ext (by norm_num)
        change h _ = (t₀ : ℝ)
        rw [hpt, hzero]
      have hR1 : hR 1 ≤ 0 := by
        have hpt : (⟨max 0 (min 1 (1 : ℝ)), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩ : Set.Icc (0 : ℝ) 1) =
            ⟨1, zero_le_one, le_rfl⟩ := Subtype.ext (by norm_num)
        change h _ ≤ 0
        rw [hpt]
        change height (g ⟨1, zero_le_one, le_rfl⟩) - 1 ≤ 0
        linarith [height_le_one (g ⟨1, zero_le_one, le_rfl⟩)]
      have h0mem : (0 : ℝ) ∈ Set.Icc (hR 1) (hR 0) := ⟨hR1, hR0 ▸ t₀.property.1.le⟩
      obtain ⟨c, hc, hRc⟩ := intermediate_value_Icc' (zero_le_one : (0 : ℝ) ≤ 1)
        hhR.continuousOn h0mem
      let tStar : Set.Icc (0 : ℝ) 1 := ⟨c, hc.1, hc.2⟩
      have hhtStar : height (g tStar) = c := by
        have hclamp : max 0 (min 1 c) = c := by
          rw [min_eq_right hc.2, max_eq_right hc.1]
        have : h tStar = 0 := by
          simpa [hR, tStar, hclamp] using hRc
        exact sub_eq_zero.mp this
      have hcpos : 0 < c := by
        rw [← hhtStar, hq tStar, height_ofProd]
        exact (q tStar).2.property.1
      refine ⟨rayMap y₀ tStar, ?_⟩
      change g tStar = rayMap y₀ tStar
      rw [hq tStar, rayMap_of_pos y₀ hcpos]
      change ray (q tStar).1 (q tStar).2 = ray y₀ ⟨c, hcpos, hc.2⟩
      congr 1
      · exact hq1_const tStar
      · exact Subtype.ext (by simpa [hq tStar] using hhtStar)
    · push Not at hall
      let S : Set ℝ := {x : ℝ | ∃ hx : x ∈ Set.Icc (0 : ℝ) 1, g ⟨x, hx⟩ = apex}
      have hSne : S.Nonempty := by
        obtain ⟨t, ht⟩ := hall
        exact ⟨t.val, t.property, ht⟩
      have hSclosed : IsClosed S := by
        have heq : S = Subtype.val '' {t : Set.Icc (0 : ℝ) 1 | height (g t) = 0} := by
          ext x
          simp only [S, mem_ofPred_eq, mem_image, height_eq_zero_iff]
          constructor
          · rintro ⟨hx, hgx⟩; exact ⟨⟨x, hx⟩, hgx, rfl⟩
          · rintro ⟨⟨y, hy⟩, hgy, rfl⟩; exact ⟨hy, hgy⟩
        rw [heq]
        exact (isClosed_singleton.preimage (continuous_height.comp hg)).isCompact.image
          continuous_subtypeVal |>.isClosed
      have hSbdd : BddBelow S := ⟨0, fun _ ⟨hx, _⟩ ↦ hx.1⟩
      let sStar : ℝ := sInf S
      have hsStar_mem : sStar ∈ S := hSclosed.csInf_mem hSne hSbdd
      obtain ⟨hsStar_Icc, hgsStar⟩ := hsStar_mem
      have hsStar_pos : 0 < sStar := by
        rcases eq_or_lt_of_le hsStar_Icc.1 with hzero' | hpos
        · exfalso
          have hg0 : g ⟨0, le_rfl, zero_le_one⟩ = apex := by
            convert hgsStar using 2
            ext; exact hzero'
          have h1 : height (g ⟨0, le_rfl, zero_le_one⟩) = (t₀ : ℝ) := by
            change height (f (rayMap y₀ ⟨0, le_rfl, zero_le_one⟩)) = (t₀ : ℝ)
            rw [rayMap_zero, h0, height_ray]
          rw [hg0, height_apex] at h1
          exact (ne_of_lt t₀.property.1) h1
        · exact hpos
      have hne_before : ∀ t : Set.Ico (0 : ℝ) sStar,
          g ⟨t.val, t.property.1, t.property.2.le.trans hsStar_Icc.2⟩ ≠ apex := by
        intro t hgt
        have hmemS : (t : ℝ) ∈ S := ⟨⟨t.property.1, t.property.2.le.trans hsStar_Icc.2⟩, hgt⟩
        exact not_le_of_gt t.property.2 (csInf_le hSbdd hmemS)
      have hgt : ∀ t : Set.Ico (0 : ℝ) sStar,
          ∃ p : Y × Set.Ioc (0 : ℝ) 1,
            g ⟨t.val, t.property.1, t.property.2.le.trans hsStar_Icc.2⟩ = ofProd p := by
        intro t
        cases ht : g ⟨t.val, t.property.1, t.property.2.le.trans hsStar_Icc.2⟩ with
        | apex => exact absurd ht (hne_before t)
        | ray y s => exact ⟨(y, s), rfl⟩
      choose q hq using hgt
      have hq_cont : Continuous q := by
        rw [isOpenEmbedding_ofProd.isEmbedding.continuous_iff]
        have : ofProd ∘ q = fun t : Set.Ico (0 : ℝ) sStar ↦
            g ⟨t.val, t.property.1, t.property.2.le.trans hsStar_Icc.2⟩ :=
          funext fun t ↦ (hq t).symm
        rw [this]
        exact hg.comp (Continuous.subtype_mk continuous_subtypeVal _)
      have hq1_const : ∀ t : Set.Ico (0 : ℝ) sStar, (q t).1 = y₀ := by
        have : PreconnectedSpace (Set.Ico (0 : ℝ) sStar) :=
          Subtype.preconnectedSpace isPreconnected_Ico
        have hsub : ((Prod.fst ∘ q) '' Set.univ).Subsingleton :=
          TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := Y) _ (subset_univ _)
            (isPreconnected_univ.image _ (continuous_fst.comp hq_cont).continuousOn)
        intro t
        have h0' : (q ⟨0, le_rfl, hsStar_pos⟩).1 = y₀ := by
          have hq0 : ofProd (q ⟨0, le_rfl, hsStar_pos⟩) = ofProd (y₀, t₀) := by
            rw [← hq]
            change f (rayMap y₀ ⟨0, le_rfl, zero_le_one⟩) = ray y₀ t₀
            rw [rayMap_zero, h0]
          exact congrArg Prod.fst (ofProd_injective hq0)
        rw [← h0']
        exact hsub ⟨t, trivial, rfl⟩ ⟨⟨0, le_rfl, hsStar_pos⟩, trivial, rfl⟩
      let hR : ℝ → ℝ := fun x ↦ h ⟨max 0 (min 1 x), le_max_left _ _,
        max_le zero_le_one (min_le_left _ _)⟩
      have hhR : Continuous hR := hh.comp
        (Continuous.subtype_mk (continuous_const.max (continuous_const.min continuous_id)) _)
      have hR0 : hR 0 = (t₀ : ℝ) := by
        have hpt : (⟨max 0 (min 1 (0 : ℝ)), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩ : Set.Icc (0 : ℝ) 1) =
            ⟨0, le_rfl, zero_le_one⟩ := Subtype.ext (by norm_num)
        change h _ = (t₀ : ℝ)
        rw [hpt, hzero]
      have hRsStar : hR sStar = -sStar := by
        have hclamp : max 0 (min 1 sStar) = sStar := by
          rw [min_eq_right hsStar_Icc.2, max_eq_right hsStar_Icc.1]
        have hpt : (⟨max 0 (min 1 sStar), le_max_left _ _,
            max_le zero_le_one (min_le_left _ _)⟩ : Set.Icc (0 : ℝ) 1) =
            ⟨sStar, hsStar_Icc⟩ := Subtype.ext hclamp
        change h _ = -sStar
        rw [hpt]
        change height (g ⟨sStar, hsStar_Icc⟩) - sStar = -sStar
        rw [hgsStar, height_apex, zero_sub]
      have h0mem : (0 : ℝ) ∈ Set.Icc (hR sStar) (hR 0) :=
        ⟨by linarith, hR0 ▸ t₀.property.1.le⟩
      obtain ⟨c, hc, hRc⟩ := intermediate_value_Icc' hsStar_Icc.1 hhR.continuousOn h0mem
      have hc_lt : c < sStar := by
        rcases eq_or_lt_of_le hc.2 with rfl | hlt
        · linarith
        · exact hlt
      have hc_Icc : c ∈ Set.Icc (0 : ℝ) 1 := ⟨hc.1, hc.2.trans hsStar_Icc.2⟩
      let tStar : Set.Icc (0 : ℝ) 1 := ⟨c, hc_Icc⟩
      let tIco : Set.Ico (0 : ℝ) sStar := ⟨c, hc.1, hc_lt⟩
      have hhtStar : height (g tStar) = c := by
        have hclamp : max 0 (min 1 c) = c := by
          rw [min_eq_right hc_Icc.2, max_eq_right hc_Icc.1]
        have : h tStar = 0 := by
          simpa [hR, tStar, hclamp] using hRc
        exact sub_eq_zero.mp this
      have hcpos : 0 < c := by
        rw [← hhtStar, show g tStar = ofProd (q tIco) from hq tIco, height_ofProd]
        exact (q tIco).2.property.1
      refine ⟨rayMap y₀ tStar, ?_⟩
      change g tStar = rayMap y₀ tStar
      rw [show g tStar = ofProd (q tIco) from hq tIco, rayMap_of_pos y₀ hcpos]
      change ray (q tIco).1 (q tIco).2 = ray y₀ ⟨c, hcpos, hc_Icc.2⟩
      congr 1
      · exact hq1_const tIco
      · exact Subtype.ext (by simpa [show g tStar = ofProd (q tIco) from hq tIco] using hhtStar)

/-! ### Separation (`T0Space`, `CompletelyRegularSpace`, `T35Space`) -/

theorem t0Space [T0Space Y] : T0Space (HedgehogCone Y) := by
  rw [t0Space_iff_inseparable]
  intro x₁ x₂ hinsep
  have hh : height x₁ = height x₂ :=
    (hinsep.map continuous_height).eq
  cases x₁ with
  | apex =>
    exact (height_eq_zero_iff.mp hh.symm).symm
  | ray y₁ t₁ =>
    cases x₂ with
    | apex =>
      exact height_eq_zero_iff.mp hh
    | ray y₂ t₂ =>
      have ht : t₁ = t₂ := Subtype.ext hh
      have hy : Inseparable y₁ y₂ := by
        rw [inseparable_iff_forall_isOpen]
        intro U hU
        have hopen : IsOpen (ofProd '' (U ×ˢ Set.univ) : Set (HedgehogCone Y)) :=
          isOpen_image_ofProd (hU.prod isOpen_univ)
        have hiff := (inseparable_iff_forall_isOpen.mp hinsep) _ hopen
        have h1 : ray y₁ t₁ ∈ ofProd '' (U ×ˢ Set.univ) ↔ y₁ ∈ U := by
          constructor
          · rintro ⟨⟨y', t'⟩, ⟨hy', _⟩, h⟩
            cases h; exact hy'
          · intro hy'; exact ⟨(y₁, t₁), ⟨hy', trivial⟩, rfl⟩
        have h2 : ray y₂ t₂ ∈ ofProd '' (U ×ˢ Set.univ) ↔ y₂ ∈ U := by
          constructor
          · rintro ⟨⟨y', t'⟩, ⟨hy', _⟩, h⟩
            cases h; exact hy'
          · intro hy'; exact ⟨(y₂, t₂), ⟨hy', trivial⟩, rfl⟩
        exact h1.symm.trans (hiff.trans h2)
      rw [hy.eq, ht]

theorem completelyRegularSpace [CompletelyRegularSpace Y] :
    CompletelyRegularSpace (HedgehogCone Y) := by
  refine ⟨fun x K hK hxK ↦ ?_⟩
  cases x with
  | apex =>
    obtain ⟨ε, hε, hball⟩ := hK.isOpen_compl.2 hxK
    let f : HedgehogCone Y → unitInterval := fun z ↦
      ⟨min 1 (height z / ε), le_min zero_le_one (div_nonneg (height_nonneg z) hε.le),
        min_le_left _ _⟩
    have hf : Continuous f := Continuous.subtype_mk
      (continuous_const.min (continuous_height.div_const ε)) _
    refine ⟨f, hf, ?_, fun z hz ↦ ?_⟩
    · ext; simp [f]
    · ext
      cases z with
      | apex => exact absurd hz hxK
      | ray y t =>
        have hge : ε ≤ (t : ℝ) := by
          by_contra hlt
          exact hball y t (not_le.mp hlt) hz
        have h1 : 1 ≤ (t : ℝ) / ε := (one_le_div hε).mpr hge
        simp [f, min_eq_left h1]
  | ray y₀ t₀ =>
    have hmem : (y₀, t₀) ∈ ofProd ⁻¹' Kᶜ := hxK
    obtain ⟨U, V, hUo, hVo, hy₀U, ht₀V, hUV⟩ :=
      isOpen_prod_iff.mp hK.isOpen_compl.1 y₀ t₀ hmem
    obtain ⟨δ', hδ', hballV⟩ := Metric.isOpen_iff.mp hVo t₀ ht₀V
    let δ : ℝ := min δ' ((t₀ : ℝ) / 2)
    have hδ : 0 < δ := lt_min hδ' (half_pos t₀.property.1)
    have hδ_le_t₀ : δ ≤ (t₀ : ℝ) / 2 := min_le_right _ _
    obtain ⟨g, hg_cont, hgy₀, hgU⟩ :=
      ‹CompletelyRegularSpace Y›.completely_regular y₀ Uᶜ hUo.isClosed_compl (not_not.mpr hy₀U)
    let bump : ℝ → ℝ := fun t ↦ max 0 (1 - |t - (t₀ : ℝ)| / δ)
    have hbump_cont : Continuous bump :=
      continuous_const.max (continuous_const.sub
        ((continuous_id.sub continuous_const).abs.div_const δ))
    have hbump_nonneg : ∀ t, 0 ≤ bump t := fun _ ↦ le_max_left _ _
    have hbump_le_one : ∀ t, bump t ≤ 1 := fun t ↦
      max_le zero_le_one (sub_le_self 1 (div_nonneg (abs_nonneg _) hδ.le))
    have hbump_zero : ∀ t, δ ≤ |t - (t₀ : ℝ)| → bump t = 0 := fun t ht ↦ by
      simp only [bump, max_eq_left_iff, sub_nonpos]
      exact (one_le_div hδ).mpr ht
    let φ : HedgehogCone Y → ℝ
      | apex => 0
      | ray y t => (1 - (g y : ℝ)) * bump (t : ℝ)
    have hφ_cont : Continuous φ := by
      refine continuous_of_const_near_apex ?_ (ε := (t₀ : ℝ) / 2) (half_pos t₀.property.1) ?_
      · exact ((continuous_const.sub (continuous_subtypeVal.comp hg_cont)).comp
          continuous_fst).mul (hbump_cont.comp (continuous_subtypeVal.comp continuous_snd))
      · intro y t ht
        have habs : δ ≤ |(t : ℝ) - (t₀ : ℝ)| := by
          rw [abs_of_neg (by linarith)]
          linarith
        simp [φ, hbump_zero _ habs]
    have hφ_nonneg : ∀ z, 0 ≤ φ z := by
      intro z
      cases z with
      | apex => exact le_rfl
      | ray y t => exact mul_nonneg (sub_nonneg.mpr (g y).property.2) (hbump_nonneg _)
    have hφ_le_one : ∀ z, φ z ≤ 1 := by
      intro z
      cases z with
      | apex => exact zero_le_one
      | ray y t =>
        calc (1 - (g y : ℝ)) * bump (t : ℝ)
            ≤ 1 * 1 := mul_le_mul (sub_le_self 1 (g y).property.1) (hbump_le_one _)
              (hbump_nonneg _) zero_le_one
          _ = 1 := one_mul 1
    let f : HedgehogCone Y → unitInterval := fun z ↦
      ⟨1 - φ z, sub_nonneg.mpr (hφ_le_one z), sub_le_self 1 (hφ_nonneg z)⟩
    have hf : Continuous f := Continuous.subtype_mk (continuous_const.sub hφ_cont) _
    refine ⟨f, hf, ?_, fun z hz ↦ ?_⟩
    · ext
      simp [f, φ, bump, hgy₀]
    · ext
      change 1 - φ z = 1
      suffices h0 : φ z = 0 by linarith
      cases z with
      | apex => rfl
      | ray y t =>
        by_cases hy : y ∈ U
        · have ht_notV : t ∉ V := fun htV ↦ hUV (mk_mem_prod hy htV) hz
          have habs : δ ≤ |(t : ℝ) - (t₀ : ℝ)| := by
            by_contra hlt
            apply ht_notV
            apply hballV
            rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
            exact (not_le.mp hlt).trans_le (min_le_left _ _)
          simp [φ, hbump_zero _ habs]
        · have hgy : (g y : ℝ) = 1 := congrArg Subtype.val (hgU hy)
          simp [φ, hgy]

theorem t35Space [T35Space Y] : T35Space (HedgehogCone Y) :=
  letI := t0Space (Y := Y)
  letI := completelyRegularSpace (Y := Y)
  ⟨⟩

/-! ### Realcompactness -/

/-- If `Y` is `T₃.₅` and realcompact, then `HedgehogCone Y` is realcompact. -/
theorem realcompactSpace [T35Space Y] [RealcompactSpace Y] :
    RealcompactSpace (HedgehogCone Y) := by
  have : T35Space (HedgehogCone Y) := t35Space
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  obtain ⟨t₀, ht₀⟩ := hF ⟨height, continuous_height⟩
  have ht₀_ge : 0 ≤ t₀ :=
    ge_of_tendsto ht₀ (Filter.Eventually.of_forall height_nonneg)
  have ht₀_le : t₀ ≤ 1 :=
    le_of_tendsto ht₀ (Filter.Eventually.of_forall height_le_one)
  rcases eq_or_lt_of_le ht₀_ge with rfl | ht₀_pos
  · refine ⟨apex, ?_⟩
    rw [← tendsto_id', tendsto_nhds]
    intro U hU h0
    obtain ⟨ε, hε, hball⟩ := hU.2 h0
    have hmem : {z : HedgehogCone Y | height z < ε} ∈ (F : Filter (HedgehogCone Y)) :=
      ht₀ (isOpen_Iio.mem_nhds hε)
    exact Filter.mem_of_superset hmem fun z hz ↦ by
      cases z with
      | apex => exact h0
      | ray y t => exact hball y t hz
  · have hS_mem : {z : HedgehogCone Y | t₀ / 2 < height z} ∈ (F : Filter (HedgehogCone Y)) :=
      ht₀ (isOpen_Ioi.mem_nhds (half_lt_self ht₀_pos))
    have hSne : {z : HedgehogCone Y | t₀ / 2 < height z}.Nonempty :=
      Filter.nonempty_of_mem hS_mem
    obtain ⟨z₀, hz₀⟩ := hSne
    have hy₀_ex : Nonempty Y := by
      cases z₀ with
      | apex =>
        have hlt : t₀ / 2 < 0 := hz₀
        linarith
      | ray y _ => exact ⟨y⟩
    obtain ⟨y_def⟩ := hy₀_ex
    let projY : HedgehogCone Y → Y
      | apex => y_def
      | ray y _ => y
    let G : Ultrafilter Y := F.map projY
    let bump : ℝ → ℝ := fun t ↦ max 0 (min 1 ((t - t₀ / 4) / (t₀ / 4)))
    have hbump_cont : Continuous bump :=
      continuous_const.max (continuous_const.min
        ((continuous_id.sub continuous_const).div_const (t₀ / 4)))
    have hbump_zero : ∀ t, t ≤ t₀ / 4 → bump t = 0 := fun t ht ↦ by
      simp only [bump, max_eq_left_iff]
      exact (min_le_right _ _).trans (div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith))
    have hbump_one : ∀ t, t₀ / 2 ≤ t → bump t = 1 := fun t ht ↦ by
      have hge : 1 ≤ (t - t₀ / 4) / (t₀ / 4) := (one_le_div (by linarith)).mpr (by linarith)
      simp [bump, min_eq_left hge]
    have hG_real : RealConvergent (G : Filter Y) := by
      intro g
      let gTilde : HedgehogCone Y → ℝ
        | apex => 0
        | ray y t => bump (t : ℝ) * g y
      have hgTilde_cont : Continuous gTilde := by
        refine continuous_of_const_near_apex ?_ (ε := t₀ / 4) (by linarith) ?_
        · exact (hbump_cont.comp (continuous_subtypeVal.comp continuous_snd)).mul
            (g.continuous.comp continuous_fst)
        · intro y t ht
          simp [gTilde, hbump_zero _ ht.le]
      obtain ⟨r, hr⟩ := hF ⟨gTilde, hgTilde_cont⟩
      refine ⟨r, ?_⟩
      change Tendsto (g ∘ projY) (F : Filter (HedgehogCone Y)) (𝓝 r)
      refine hr.congr' ?_
      filter_upwards [hS_mem] with z hz
      cases z with
      | apex =>
        have hlt : t₀ / 2 < 0 := hz
        linarith
      | ray y t =>
        have hlt : t₀ / 2 < (t : ℝ) := hz
        simp [gTilde, projY, hbump_one _ hlt.le]
    have hG_conv : ∃ y : Y, (G : Filter Y) ≤ 𝓝 y := by
      let ev : C(Y, ℝ) → ℝ := fun g ↦ (hG_real g).choose
      have hev : Tendsto realEvaluation (G : Filter Y) (𝓝 ev) :=
        tendsto_pi_nhds.mpr fun g ↦ (hG_real g).choose_spec
      have hev_cl : ev ∈ closure (range (realEvaluation : Y → C(Y, ℝ) → ℝ)) :=
        mem_closure_of_tendsto hev (Filter.Eventually.of_forall fun y ↦ ⟨y, rfl⟩)
      rw [RealcompactSpace.isClosedEmbedding_realEvaluation.isClosed_range.closure_eq] at hev_cl
      obtain ⟨y, hy⟩ := hev_cl
      rw [← hy] at hev
      exact ⟨y, RealcompactSpace.isClosedEmbedding_realEvaluation.isEmbedding.tendsto_nhds_iff.mpr
        hev⟩
    obtain ⟨y, hy⟩ := hG_conv
    let t₀' : Set.Ioc (0 : ℝ) 1 := ⟨t₀, ht₀_pos, ht₀_le⟩
    refine ⟨ray y t₀', ?_⟩
    rw [← tendsto_id', tendsto_nhds]
    intro U hU hmem
    obtain ⟨V, W, hVo, hWo, hyV, ht₀W, hVW⟩ :=
      isOpen_prod_iff.mp hU.1 y t₀' hmem
    have hV_mem : projY ⁻¹' V ∈ (F : Filter (HedgehogCone Y)) := hy (hVo.mem_nhds hyV)
    obtain ⟨W₀, hW₀o, hW₀⟩ := isOpen_induced_iff.mp hWo
    have ht₀W₀ : t₀ ∈ W₀ := by
      have : t₀' ∈ Subtype.val ⁻¹' W₀ := by rw [hW₀]; exact ht₀W
      exact this
    have hW_mem : height ⁻¹' W₀ ∈ (F : Filter (HedgehogCone Y)) := ht₀ (hW₀o.mem_nhds ht₀W₀)
    filter_upwards [hS_mem, hV_mem, hW_mem] with z hzS hzV hzW
    cases z with
    | apex =>
      have hlt : t₀ / 2 < 0 := hzS
      linarith
    | ray y' t' =>
      have hpW : t' ∈ W := by
        rw [← hW₀]; exact hzW
      exact hVW (mk_mem_prod hzV hpW)

/-! ### Non-pseudocompactness and closed-hereditary failures -/

/-- If `Y` has a continuous real-valued function that is not bounded above, then
`HedgehogCone Y` is not pseudocompact. -/
theorem not_pseudocompactSpace (φ : C(Y, ℝ)) (hunb : ¬BddAbove (Set.range φ)) :
    ¬PseudocompactSpace (HedgehogCone Y) := by
  intro hp
  let bump : ℝ → ℝ := fun t ↦ max 0 (2 * t - 1)
  have hbump_cont : Continuous bump :=
    continuous_const.max ((continuous_const.mul continuous_id).sub continuous_const)
  let Φ : HedgehogCone Y → ℝ
    | apex => 0
    | ray y t => bump (t : ℝ) * φ y
  have hΦ_cont : Continuous Φ := by
    refine continuous_of_const_near_apex ?_ (ε := 1 / 2) (by norm_num) ?_
    · exact (hbump_cont.comp (continuous_subtypeVal.comp continuous_snd)).mul
        (φ.continuous.comp continuous_fst)
    · intro y t ht
      have hb : bump (t : ℝ) = 0 := by
        simp only [bump, max_eq_left_iff]; linarith
      simp [Φ, hb]
  obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range (X := HedgehogCone Y) ⟨Φ, hΦ_cont⟩
  apply hunb
  refine ⟨M, ?_⟩
  rintro _ ⟨y, rfl⟩
  have h1 : Φ (ray y ⟨1, zero_lt_one, le_rfl⟩) = φ y := by
    simp [Φ, bump]; norm_num
  rw [← h1]
  exact hM ⟨ray y ⟨1, zero_lt_one, le_rfl⟩, rfl⟩

/-- `HedgehogCone Y` fails `NormalSpace` if `Y` does. -/
theorem not_normalSpace (h : ¬NormalSpace Y) : ¬NormalSpace (HedgehogCone Y) := fun _ ↦
  h (isClosedEmbedding_slice ⟨1, zero_lt_one, le_rfl⟩).normalSpace

/-- `HedgehogCone Y` fails `FullyT4Space` if `Y` is not normal. -/
theorem not_fullyT4Space_of_not_normalSpace (h : ¬NormalSpace Y) :
    ¬FullyT4Space (HedgehogCone Y) := fun _ ↦
  not_normalSpace h inferInstance

/-- `HedgehogCone Y` fails `CountablyParacompactSpace` if `Y` does. -/
theorem not_countablyParacompactSpace (h : ¬CountablyParacompactSpace Y) :
    ¬CountablyParacompactSpace (HedgehogCone Y) := fun _ ↦
  h (isClosedEmbedding_slice ⟨1, zero_lt_one, le_rfl⟩).countablyParacompactSpace

/-- `HedgehogCone Y` fails `CountablyMetacompactSpace` if `Y` does. -/
theorem not_countablyMetacompactSpace (h : ¬CountablyMetacompactSpace Y) :
    ¬CountablyMetacompactSpace (HedgehogCone Y) := fun _ ↦
  h (isClosedEmbedding_slice ⟨1, zero_lt_one, le_rfl⟩).countablyMetacompactSpace

/-- `HedgehogCone Y` fails `MetacompactSpace` if `Y` does. -/
theorem not_metacompactSpace (h : ¬MetacompactSpace Y) :
    ¬MetacompactSpace (HedgehogCone Y) := fun _ ↦
  h (isClosedEmbedding_slice ⟨1, zero_lt_one, le_rfl⟩).metacompactSpace

/-- `HedgehogCone Y` fails `HereditarilyParacompactSpace` if `Y` is not paracompact. -/
theorem not_hereditarilyParacompactSpace (h : ¬ParacompactSpace Y) :
    ¬HereditarilyParacompactSpace (HedgehogCone Y) := fun hhp ↦ by
  have : ParacompactSpace (Set.univ : Set (HedgehogCone Y)) := hhp.out Set.univ
  have : ParacompactSpace (HedgehogCone Y) :=
    (Homeomorph.Set.univ (HedgehogCone Y)).symm.isClosedEmbedding.paracompactSpace
  exact h (isClosedEmbedding_slice ⟨1, zero_lt_one, le_rfl⟩).paracompactSpace

end Topology

section Submetrizable

/-- The cone metric `d((y₁, t₁), (y₂, t₂)) = |t₁ - t₂| + min(t₁, t₂) * min(1, dist y₁ y₂)`
for a metric space `Y`. -/
private noncomputable def coneDist [MetricSpace Y] : HedgehogCone Y → HedgehogCone Y → ℝ
  | apex, apex => 0
  | apex, ray _ t => (t : ℝ)
  | ray _ t, apex => (t : ℝ)
  | ray y₁ t₁, ray y₂ t₂ =>
      |(t₁ : ℝ) - (t₂ : ℝ)| + min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂)

private theorem coneDist_self [MetricSpace Y] (x : HedgehogCone Y) : coneDist x x = 0 := by
  cases x with
  | apex => rfl
  | ray _ _ => simp [coneDist]

private theorem coneDist_comm [MetricSpace Y] (x z : HedgehogCone Y) :
    coneDist x z = coneDist z x := by
  cases x <;> cases z <;> simp [coneDist, abs_sub_comm, min_comm, dist_comm]

private theorem coneDist_triangle [MetricSpace Y] (x y z : HedgehogCone Y) :
    coneDist x z ≤ coneDist x y + coneDist y z := by
  cases x with
  | apex =>
    cases y with
    | apex => simp [coneDist]
    | ray y₂ t₂ =>
      cases z with
      | apex =>
        simp only [coneDist]
        linarith [t₂.property.1]
      | ray y₃ t₃ =>
        simp only [coneDist]
        have h1 : (t₃ : ℝ) ≤ (t₂ : ℝ) + |(t₂ : ℝ) - (t₃ : ℝ)| := by
          linarith [neg_le_abs ((t₂ : ℝ) - (t₃ : ℝ))]
        have h2 : 0 ≤ min (t₂ : ℝ) (t₃ : ℝ) * min 1 (dist y₂ y₃) :=
          mul_nonneg (le_min t₂.property.1.le t₃.property.1.le) (le_min zero_le_one dist_nonneg)
        linarith
  | ray y₁ t₁ =>
    cases z with
    | apex =>
      cases y with
      | apex =>
        simp only [coneDist, add_zero]
        exact le_rfl
      | ray y₂ t₂ =>
        simp only [coneDist]
        have h1 : (t₁ : ℝ) ≤ |(t₁ : ℝ) - (t₂ : ℝ)| + (t₂ : ℝ) := by
          linarith [le_abs_self ((t₁ : ℝ) - (t₂ : ℝ))]
        have h2 : 0 ≤ min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂) :=
          mul_nonneg (le_min t₁.property.1.le t₂.property.1.le) (le_min zero_le_one dist_nonneg)
        linarith
    | ray y₃ t₃ =>
      cases y with
      | apex =>
        simp only [coneDist]
        have hd : min 1 (dist y₁ y₃) ≤ 1 := min_le_left _ _
        have hm : 0 ≤ min (t₁ : ℝ) (t₃ : ℝ) := le_min t₁.property.1.le t₃.property.1.le
        have hmul : min (t₁ : ℝ) (t₃ : ℝ) * min 1 (dist y₁ y₃) ≤
            min (t₁ : ℝ) (t₃ : ℝ) := by
          simpa using mul_le_mul_of_nonneg_left hd hm
        have hmax : |(t₁ : ℝ) - (t₃ : ℝ)| + min (t₁ : ℝ) (t₃ : ℝ) ≤
            (t₁ : ℝ) + (t₃ : ℝ) := by
          rcases le_total (t₁ : ℝ) (t₃ : ℝ) with hle | hle
          · rw [abs_of_nonpos (sub_nonpos.mpr hle), min_eq_left hle]
            linarith [t₁.property.1]
          · rw [abs_of_nonneg (sub_nonneg.mpr hle), min_eq_right hle]
            linarith [t₃.property.1]
        linarith
      | ray y₂ t₂ =>
        simp only [coneDist]
        have hd_tri : min 1 (dist y₁ y₃) ≤
            min 1 (dist y₁ y₂) + min 1 (dist y₂ y₃) := by
          rcases le_or_gt 1 (dist y₁ y₂) with h12 | h12
          · rw [min_eq_left h12]
            exact (min_le_left _ _).trans (le_add_of_nonneg_right (le_min zero_le_one dist_nonneg))
          · rcases le_or_gt 1 (dist y₂ y₃) with h23 | h23
            · rw [min_eq_left h23]
              exact (min_le_left _ _).trans (le_add_of_nonneg_left (le_min zero_le_one dist_nonneg))
            · rw [min_eq_right h12.le, min_eq_right h23.le]
              exact (min_le_right _ _).trans (dist_triangle y₁ y₂ y₃)
        by_cases hmid : min (t₁ : ℝ) (t₃ : ℝ) ≤ (t₂ : ℝ)
        · have h1 : min (t₁ : ℝ) (t₃ : ℝ) ≤ min (t₁ : ℝ) (t₂ : ℝ) :=
            le_min (min_le_left _ _) hmid
          have h2 : min (t₁ : ℝ) (t₃ : ℝ) ≤ min (t₂ : ℝ) (t₃ : ℝ) :=
            le_min hmid (min_le_right _ _)
          have h0 : 0 ≤ min (t₁ : ℝ) (t₃ : ℝ) := le_min t₁.property.1.le t₃.property.1.le
          have hd1 : 0 ≤ min 1 (dist y₁ y₂) := le_min zero_le_one dist_nonneg
          have hd2 : 0 ≤ min 1 (dist y₂ y₃) := le_min zero_le_one dist_nonneg
          have hterm : min (t₁ : ℝ) (t₃ : ℝ) * min 1 (dist y₁ y₃) ≤
              min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂) +
              min (t₂ : ℝ) (t₃ : ℝ) * min 1 (dist y₂ y₃) := by
            calc min (t₁ : ℝ) (t₃ : ℝ) * min 1 (dist y₁ y₃)
                ≤ min (t₁ : ℝ) (t₃ : ℝ) * (min 1 (dist y₁ y₂) + min 1 (dist y₂ y₃)) :=
                  mul_le_mul_of_nonneg_left hd_tri h0
              _ = min (t₁ : ℝ) (t₃ : ℝ) * min 1 (dist y₁ y₂) +
                  min (t₁ : ℝ) (t₃ : ℝ) * min 1 (dist y₂ y₃) := mul_add _ _ _
              _ ≤ min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂) +
                  min (t₂ : ℝ) (t₃ : ℝ) * min 1 (dist y₂ y₃) :=
                  add_le_add (mul_le_mul_of_nonneg_right h1 hd1)
                    (mul_le_mul_of_nonneg_right h2 hd2)
          have habs : |(t₁ : ℝ) - (t₃ : ℝ)| ≤
              |(t₁ : ℝ) - (t₂ : ℝ)| + |(t₂ : ℝ) - (t₃ : ℝ)| := by
            simpa [Real.dist_eq] using dist_triangle (t₁ : ℝ) (t₂ : ℝ) (t₃ : ℝ)
          linarith
        · push Not at hmid
          have h21 : (t₂ : ℝ) < (t₁ : ℝ) := lt_of_lt_of_le hmid (min_le_left _ _)
          have h23 : (t₂ : ℝ) < (t₃ : ℝ) := lt_of_lt_of_le hmid (min_le_right _ _)
          rw [min_eq_right h21.le, min_eq_left h23.le]
          have hterm1 : (min (t₁ : ℝ) (t₃ : ℝ) - (t₂ : ℝ)) * min 1 (dist y₁ y₃) ≤
              min (t₁ : ℝ) (t₃ : ℝ) - (t₂ : ℝ) := by
            simpa using mul_le_mul_of_nonneg_left (min_le_left 1 (dist y₁ y₃))
              (sub_nonneg.mpr hmid.le)
          have hterm2 : (t₂ : ℝ) * min 1 (dist y₁ y₃) ≤
              (t₂ : ℝ) * min 1 (dist y₁ y₂) + (t₂ : ℝ) * min 1 (dist y₂ y₃) := by
            calc (t₂ : ℝ) * min 1 (dist y₁ y₃)
                ≤ (t₂ : ℝ) * (min 1 (dist y₁ y₂) + min 1 (dist y₂ y₃)) :=
                  mul_le_mul_of_nonneg_left hd_tri t₂.property.1.le
              _ = _ := mul_add _ _ _
          have habs : |(t₁ : ℝ) - (t₃ : ℝ)| + (min (t₁ : ℝ) (t₃ : ℝ) - (t₂ : ℝ)) ≤
              |(t₁ : ℝ) - (t₂ : ℝ)| + |(t₂ : ℝ) - (t₃ : ℝ)| := by
            rw [abs_of_pos (sub_pos.mpr h21), abs_of_neg (sub_neg.mpr h23)]
            rcases le_total (t₁ : ℝ) (t₃ : ℝ) with hle | hle
            · rw [abs_of_nonpos (sub_nonpos.mpr hle), min_eq_left hle]; linarith
            · rw [abs_of_nonneg (sub_nonneg.mpr hle), min_eq_right hle]; linarith
          linarith

private theorem eq_of_coneDist_eq_zero [MetricSpace Y] {x z : HedgehogCone Y}
    (h : coneDist x z = 0) : x = z := by
  cases x with
  | apex =>
    cases z with
    | apex => rfl
    | ray _ t => exact absurd h (ne_of_gt t.property.1)
  | ray y₁ t₁ =>
    cases z with
    | apex => exact absurd h (ne_of_gt t₁.property.1)
    | ray y₂ t₂ =>
      simp only [coneDist] at h
      have h1 : 0 ≤ |(t₁ : ℝ) - (t₂ : ℝ)| := abs_nonneg _
      have h2 : 0 ≤ min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂) :=
        mul_nonneg (le_min t₁.property.1.le t₂.property.1.le) (le_min zero_le_one dist_nonneg)
      have ha : |(t₁ : ℝ) - (t₂ : ℝ)| = 0 := by linarith
      have hb : min (t₁ : ℝ) (t₂ : ℝ) * min 1 (dist y₁ y₂) = 0 := by linarith
      have ht : t₁ = t₂ := Subtype.ext (sub_eq_zero.mp (abs_eq_zero.mp ha))
      have hpos : 0 < min (t₁ : ℝ) (t₂ : ℝ) := lt_min t₁.property.1 t₂.property.1
      have hd : min 1 (dist y₁ y₂) = 0 := (mul_eq_zero.mp hb).resolve_left (ne_of_gt hpos)
      have hdist : dist y₁ y₂ = 0 := by
        rcases min_cases 1 (dist y₁ y₂) with ⟨heq, _⟩ | ⟨heq, _⟩
        · linarith
        · linarith
      rw [dist_eq_zero.mp hdist, ht]

/-- Given a metric space structure on `Y`, build the cone metric space structure on
`HedgehogCone Y`. -/
@[instance_reducible]
private noncomputable def coneMetricSpace [MetricSpace Y] : MetricSpace (HedgehogCone Y) where
  dist := coneDist
  dist_self := coneDist_self
  dist_comm := coneDist_comm
  dist_triangle := coneDist_triangle
  eq_of_dist_eq_zero := eq_of_coneDist_eq_zero

private theorem instTopologicalSpace_mono {t₁ t₂ : TopologicalSpace Y} (hle : t₁ ≤ t₂) :
    @instTopologicalSpace Y t₁ ≤ @instTopologicalSpace Y t₂ := by
  rw [TopologicalSpace.le_def]
  intro U hU
  refine ⟨?_, hU.2⟩
  exact (inf_le_inf (induced_mono hle) le_rfl) _ hU.1

private theorem hedgehogCone_le_coneMetricSpace [MetricSpace Y] :
    (instTopologicalSpace : TopologicalSpace (HedgehogCone Y)) ≤
      (coneMetricSpace (Y := Y)).toUniformSpace.toTopologicalSpace := by
  let mCone := coneMetricSpace (Y := Y)
  rw [TopologicalSpace.le_def]
  intro U hU
  rw [isOpen_iff]
  refine ⟨?_, fun h0 ↦ ?_⟩
  · rw [isOpen_iff_forall_mem_open]
    intro p hp
    obtain ⟨r, hr, hball⟩ := @Metric.isOpen_iff (HedgehogCone Y) mCone.toPseudoMetricSpace U |>.mp
      hU (ofProd p) hp
    have hdist_cont : Continuous (fun q : Y × Set.Ioc (0 : ℝ) 1 ↦
        coneDist (ofProd q) (ofProd p)) := by
      have h1 : Continuous (fun q : Y × Set.Ioc (0 : ℝ) 1 ↦
          |(q.2 : ℝ) - (p.2 : ℝ)|) :=
        ((continuous_subtypeVal.comp continuous_snd).sub continuous_const).abs
      have h2 : Continuous (fun q : Y × Set.Ioc (0 : ℝ) 1 ↦
          min (q.2 : ℝ) (p.2 : ℝ)) :=
        (continuous_subtypeVal.comp continuous_snd).min continuous_const
      have h3 : Continuous (fun q : Y × Set.Ioc (0 : ℝ) 1 ↦
          min (1 : ℝ) (dist q.1 p.1)) :=
        continuous_const.min (continuous_dist.comp (continuous_fst.prodMk continuous_const))
      exact h1.add (h2.mul h3)
    refine ⟨{q | coneDist (ofProd q) (ofProd p) < r}, fun q hq ↦ hball hq,
      isOpen_Iio.preimage hdist_cont, ?_⟩
    change coneDist (ofProd p) (ofProd p) < r
    rwa [coneDist_self]
  · obtain ⟨r, hr, hball⟩ := @Metric.isOpen_iff (HedgehogCone Y) mCone.toPseudoMetricSpace U |>.mp
      hU apex h0
    exact ⟨r, hr, fun y t ht ↦ hball ht⟩

/-- If `Y` is submetrizable, then `HedgehogCone Y` is submetrizable. -/
theorem submetrizableSpace [tY : TopologicalSpace Y] [hsub : SubmetrizableSpace Y] :
    SubmetrizableSpace (HedgehogCone Y) := by
  obtain ⟨tM, hle, hmet⟩ := hsub.exists_metrizable_le
  let mY : MetricSpace Y := @TopologicalSpace.metrizableSpaceMetric Y tM hmet
  let mCone := @coneMetricSpace Y mY
  have hmetCone : @MetrizableSpace (HedgehogCone Y) mCone.toUniformSpace.toTopologicalSpace := by
    let : MetricSpace (HedgehogCone Y) := mCone
    infer_instance
  exact @SubmetrizableSpace.mk (HedgehogCone Y) (@instTopologicalSpace Y tY)
    ⟨mCone.toUniformSpace.toTopologicalSpace,
      (instTopologicalSpace_mono hle).trans (@hedgehogCone_le_coneMetricSpace Y mY),
      hmetCone⟩

end Submetrizable

end HedgehogCone

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Operators.OnePoint
section _Consolidated_007

/-!
# Countability and separation properties of the one-point compactification

Mathlib's `OnePoint X` is the one-point (Alexandroff) compactification of `X`. It is always
compact (a Mathlib instance), and it is Hausdorff when `X` is Hausdorff and weakly
locally compact (through Mathlib's instance `NormalSpace (OnePoint X)`). This file adds:

* the converse for the Hausdorff property: if `OnePoint X` is Hausdorff, then `X` is Hausdorff and
  weakly locally compact;
* separability: `OnePoint X` is separable if and only if `X` is, since adding the point at
  infinity to a countable dense subset of `X` gives a countable dense subset of `OnePoint X`;
* first and second countability pass from `OnePoint X` down to `X`, an open subspace;
* countability: `OnePoint X` is countable if and only if `X` is
  (`TopologyByExample.countable_onePoint_iff`).

## Main statements

* `TopologyByExample.t2Space_onePoint`: `OnePoint X` is Hausdorff if `X` is Hausdorff and weakly
  locally compact.
* `TopologyByExample.t2Space_onePoint_iff`: the converse as well.
* `TopologyByExample.separableSpace_onePoint_iff`: `OnePoint X` is separable if and only if `X`
  is.
* `TopologyByExample.scatteredSpace_onePoint_iff`, `TopologyByExample.ccc_onePoint_iff`:
  scatteredness and the countable chain condition of the one-point compactification.

## Separation axioms

`OnePoint X` is T₀ (respectively T₁) if and only if `X` is, and T₂½ if and only if `X` is Hausdorff
and weakly locally compact; for a T₁ space `X` the same holds for regularity, complete regularity
and normality (`TopologyByExample.t0Space_onePoint_iff`, `TopologyByExample.t1Space_onePoint_iff`,
`TopologyByExample.t25Space_onePoint_iff`, `TopologyByExample.normalSpace_onePoint_iff`, ...).
Regularity, complete regularity, complete normality and perfect normality pass to `X`, an open
subspace; and if `X` is not normal, `OnePoint X` is not completely normal
(`TopologyByExample.not_completelyNormalSpace_onePoint`).

## Compactness properties

`OnePoint X` is sequentially compact if `X` is (`TopologyByExample.seqCompactSpace_onePoint`, an
instance). If `X` is T₁ and the point at infinity has a countable neighbourhood base, then `X` is
σ-compact (`TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty`).

## Connectedness properties

`X` is an open subspace of `OnePoint X`, so local connectedness, local path connectedness, total
disconnectedness, total separatedness and zero-dimensionality pass from `OnePoint X` to `X`
(`TopologyByExample.locallyConnectedSpace_of_onePoint`, ...,
`TopologyByExample.zeroDimensionalSpace_of_onePoint`). Conversely, the one-point compactification
of a weakly locally compact zero-dimensional space is zero-dimensional
(`TopologyByExample.zeroDimensionalSpace_onePoint`, an instance, with no Hausdorff assumption), and
that of a locally connected space is locally connected if the point at infinity has a base of
preconnected neighbourhoods (`TopologyByExample.locallyConnectedSpace_onePoint`). If `X` is
connected, then either `X` is compact or `OnePoint X` is connected
(`TopologyByExample.compactSpace_or_preconnectedSpace_onePoint`): when `X` is not compact it is
dense in `OnePoint X`. Extremal disconnectedness and total path disconnectedness also pass from
`OnePoint X` to `X` (`TopologyByExample.extremallyDisconnected_of_onePoint`,
`TopologyByExample.totallyPathDisconnectedSpace_of_onePoint`).

## Tags

one-point compactification, Alexandroff compactification, separable, Hausdorff, sequentially
compact, locally connected, zero-dimensional, countable, extremally disconnected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The one-point compactification of a Hausdorff, weakly locally compact space is Hausdorff. -/
theorem t2Space_onePoint [T2Space X] [WeaklyLocallyCompactSpace X] : T2Space (OnePoint X) :=
  inferInstance

/-- If the one-point compactification of `X` is Hausdorff, then `X` is weakly locally compact:
a point of `X` and the point at infinity have disjoint open neighbourhoods `U` and `V`, and the
complement of `V` is a compact set of `X` containing `U`. -/
theorem weaklyLocallyCompactSpace_of_t2Space_onePoint [T2Space (OnePoint X)] :
    WeaklyLocallyCompactSpace X where
  exists_compact_mem_nhds x := by
    obtain ⟨U, V, hU, hV, hxU, hVinf, hUV⟩ := t2_separation (OnePoint.coe_ne_infty x)
    refine ⟨((↑) ⁻¹' V : Set X)ᶜ, ((isOpen_iff_of_mem hVinf).1 hV).2, ?_⟩
    refine mem_of_superset ((hU.preimage continuous_coe).mem_nhds hxU) fun y hyU hyV ↦ ?_
    exact hUV.le_bot ⟨hyU, hyV⟩

/-- The one-point compactification of `X` is Hausdorff if and only if `X` is Hausdorff and weakly
locally compact. -/
theorem t2Space_onePoint_iff :
    T2Space (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ ⟨isOpenEmbedding_coe.isEmbedding.t2Space,
    weaklyLocallyCompactSpace_of_t2Space_onePoint⟩, fun ⟨_, _⟩ ↦ t2Space_onePoint⟩

/-- The one-point compactification of a separable space is separable: a countable dense subset of
`X` together with the point at infinity is dense. -/
instance [SeparableSpace X] : SeparableSpace (OnePoint X) := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense X
  refine ⟨⟨insert ∞ ((↑) '' D), (hDc.image _).insert _, ?_⟩⟩
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun z ↦ ?_)
  cases z with
  | infty => exact subset_closure (mem_insert _ _)
  | coe x =>
    refine closure_mono (subset_insert _ _) ?_
    exact image_closure_subset_closure_image continuous_coe ⟨x, hD.closure_eq ▸ mem_univ x, rfl⟩

/-- The one-point compactification of `X` is separable if and only if `X` is. -/
theorem separableSpace_onePoint_iff : SeparableSpace (OnePoint X) ↔ SeparableSpace X :=
  ⟨fun _ ↦ isOpenEmbedding_coe.separableSpace, fun _ ↦ inferInstance⟩

/-- If the one-point compactification of `X` is first countable, then so is `X`. -/
theorem firstCountableTopology_of_onePoint [FirstCountableTopology (OnePoint X)] :
    FirstCountableTopology X :=
  isOpenEmbedding_coe.isEmbedding.firstCountableTopology

/-- If the one-point compactification of `X` is second countable, then so is `X`. -/
theorem secondCountableTopology_of_onePoint [SecondCountableTopology (OnePoint X)] :
    SecondCountableTopology X :=
  isOpenEmbedding_coe.isInducing.secondCountableTopology

/-! ### The one-point compactification -/

section OnePoint

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- The one-point compactification of `X` is countable if and only if `X` is. -/
theorem countable_onePoint_iff : Countable (OnePoint X) ↔ Countable X :=
  Option.countable_iff

/-- The one-point compactification of `X` is T₀ if and only if `X` is. -/
theorem t0Space_onePoint_iff : T0Space (OnePoint X) ↔ T0Space X :=
  ⟨fun _ ↦ isOpenEmbedding_coe.isEmbedding.t0Space, fun _ ↦ inferInstance⟩

/-- The one-point compactification of `X` is T₁ if and only if `X` is. -/
theorem t1Space_onePoint_iff : T1Space (OnePoint X) ↔ T1Space X :=
  ⟨fun _ ↦ isOpenEmbedding_coe.isEmbedding.t1Space, fun _ ↦ inferInstance⟩

/-- The one-point compactification of a Hausdorff, weakly locally compact space is normal and
T₁, hence completely regular, regular and T₂½. -/
theorem t25Space_onePoint [T2Space X] [WeaklyLocallyCompactSpace X] : T25Space (OnePoint X) :=
  inferInstance

/-- The one-point compactification of `X` is T₂½ if and only if `X` is Hausdorff and weakly
locally compact. -/
theorem t25Space_onePoint_iff :
    T25Space (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ t25Space_onePoint⟩

/-- The one-point compactification of a T₁ space `X` is regular if and only if `X` is Hausdorff and
weakly locally compact. -/
theorem regularSpace_onePoint_iff [T1Space X] :
    RegularSpace (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- The one-point compactification of a T₁ space `X` is completely regular if and only if `X` is
Hausdorff and weakly locally compact. -/
theorem completelyRegularSpace_onePoint_iff [T1Space X] :
    CompletelyRegularSpace (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- The one-point compactification of a T₁ space `X` is normal if and only if `X` is Hausdorff and
weakly locally compact. -/
theorem normalSpace_onePoint_iff [T1Space X] :
    NormalSpace (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If the one-point compactification of `X` is regular, then so is `X`. -/
theorem regularSpace_of_onePoint [RegularSpace (OnePoint X)] : RegularSpace X :=
  isOpenEmbedding_coe.isInducing.regularSpace

/-- If the one-point compactification of `X` is completely regular, then so is `X`. -/
theorem completelyRegularSpace_of_onePoint [CompletelyRegularSpace (OnePoint X)] :
    CompletelyRegularSpace X :=
  isOpenEmbedding_coe.isInducing.completelyRegularSpace

/-- If the one-point compactification of `X` is completely normal, then so is `X`. -/
theorem completelyNormalSpace_of_onePoint [CompletelyNormalSpace (OnePoint X)] :
    CompletelyNormalSpace X :=
  isOpenEmbedding_coe.isInducing.completelyNormalSpace

/-- If the one-point compactification of `X` is perfectly normal, then so is `X`. -/
theorem perfectlyNormalSpace_of_onePoint [PerfectlyNormalSpace (OnePoint X)] :
    PerfectlyNormalSpace X :=
  isOpenEmbedding_coe.isInducing.perfectlyNormalSpace

/-- The one-point compactification of a space that is not normal is not completely normal. -/
theorem not_completelyNormalSpace_onePoint (h : ¬NormalSpace X) :
    ¬CompletelyNormalSpace (OnePoint X) :=
  not_completelyNormalSpace_of_isInducing isOpenEmbedding_coe.isInducing h

end OnePoint

/-! ### Compactness properties -/

section OnePointCompactness

variable {X : Type*} [TopologicalSpace X]

/-- The one-point compactification of a sequentially compact space is sequentially compact: a
sequence either takes the value `∞` infinitely often, or eventually lies in `X` and has a
subsequence converging in `X`. -/
instance seqCompactSpace_onePoint [SeqCompactSpace X] : SeqCompactSpace (OnePoint X) := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hinf : ∃ᶠ n in atTop, u n = ∞
  · obtain ⟨φ, hφ, hu⟩ := extraction_of_frequently_atTop hinf
    exact ⟨∞, mem_univ _, φ, hφ, tendsto_const_nhds.congr fun n ↦ (hu n).symm⟩
  · have hX : ∀ᶠ n in atTop, ∃ x : X, u n = x := (not_frequently.1 hinf).mono fun n hn ↦ by
      cases h : u n with
      | infty => exact absurd h hn
      | coe x => exact ⟨x, rfl⟩
    obtain ⟨φ, hφ, hu⟩ := extraction_of_eventually_atTop hX
    choose v hv using hu
    obtain ⟨a, -, ψ, hψ, ha⟩ := (isSeqCompact_univ : IsSeqCompact (univ : Set X))
      (fun n ↦ mem_univ (v n))
    refine ⟨a, mem_univ _, φ ∘ ψ, hφ.comp hψ, ((continuous_coe.tendsto a).comp ha).congr
      fun n ↦ ?_⟩
    simp [hv]

/-- If the point at infinity of the one-point compactification of a T₁ space `X` has a countable
neighbourhood basis, then `X` is σ-compact: the complements of the basic neighbourhoods are
compact sets of `X`, and every point of `X` lies in one of them, since `{x}ᶜ` is a neighbourhood
of `∞`. -/
theorem sigmaCompactSpace_of_isCountablyGenerated_nhds_infty [T1Space X]
    [(𝓝 (∞ : OnePoint X)).IsCountablyGenerated] : SigmaCompactSpace X := by
  obtain ⟨K, hK, hKb⟩ := (hasBasis_nhds_infty (X := X)).exists_antitone_subbasis
  refine ⟨⟨K, fun n ↦ (hK n).2, eq_univ_of_forall fun x ↦ ?_⟩⟩
  obtain ⟨n, -, hn⟩ := hKb.toHasBasis.mem_iff.1
    (isClosed_singleton.isOpen_compl.mem_nhds (OnePoint.coe_ne_infty x).symm :
      ({(x : OnePoint X)}ᶜ : Set (OnePoint X)) ∈ 𝓝 ∞)
  refine mem_iUnion.2 ⟨n, ?_⟩
  by_contra hx
  exact hn (Or.inl ⟨x, hx, rfl⟩) rfl

end OnePointCompactness

/-! ### Connectedness properties -/

section OnePointConnectedness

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

/-- The one-point compactification of a locally connected space is locally connected, provided
the point at infinity has a neighbourhood base of preconnected sets. -/
theorem locallyConnectedSpace_onePoint [LocallyConnectedSpace X] {ι : Type*} {p : ι → Prop}
    {s : ι → Set (OnePoint X)} (h : (𝓝 (∞ : OnePoint X)).HasBasis p s)
    (hs : ∀ i, p i → IsPreconnected (s i)) : LocallyConnectedSpace (OnePoint X) := by
  refine locallyConnectedSpace_iff_connected_subsets.2 fun x U hU ↦ ?_
  induction x using OnePoint.rec with
  | infty =>
    obtain ⟨i, hi, hiU⟩ := h.mem_iff.1 hU
    exact ⟨s i, h.mem_of_mem hi, hs i hi, hiU⟩
  | coe x =>
    rw [nhds_coe_eq, mem_map] at hU
    obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 ‹_› x _ hU
    refine ⟨(↑) '' V, ?_, hVc.image _ continuous_coe.continuousOn, ?_⟩
    · rw [nhds_coe_eq]
      exact image_mem_map hV
    · rintro _ ⟨y, hy, rfl⟩
      exact hVU hy

/-- If `X` is connected, then `X` is compact or its one-point compactification is connected: when
`X` is not compact it is dense in `OnePoint X`, and the closure of a connected set is connected. -/
theorem compactSpace_or_preconnectedSpace_onePoint [PreconnectedSpace X] :
    CompactSpace X ∨ PreconnectedSpace (OnePoint X) := by
  by_cases h : CompactSpace X
  · exact Or.inl h
  · have := not_compactSpace_iff.1 h
    exact Or.inr inferInstance

end OnePointConnectedness

end TopologyByExample

/-! ### Discreteness, scatteredness, extremal disconnectedness and total path disconnectedness -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### The one-point compactification and the closed extension -/

/-- The one-point compactification of a scattered space is scattered: a set meeting the space
has an isolated point there, and otherwise it is the point at infinity alone. -/
instance [ScatteredSpace X] : ScatteredSpace (OnePoint X) := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases h : (s ∩ range ((↑) : X → OnePoint X)).Nonempty
  · exact ScatteredSpace.exists_isolated_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe h
  · obtain ⟨z, hz⟩ := hs
    have hinf : s ⊆ {(OnePoint.infty : OnePoint X)} := fun w hw ↦ by
      induction w using OnePoint.rec with
      | infty => rfl
      | coe x => exact absurd ⟨_, hw, x, rfl⟩ h
    exact ⟨z, hz, univ, univ_mem, fun w hw ↦ (hinf hw.2).trans (hinf hz).symm⟩

/-- The one-point compactification of `X` is scattered if and only if `X` is. -/
theorem scatteredSpace_onePoint_iff : ScatteredSpace (OnePoint X) ↔ ScatteredSpace X :=
  ⟨fun _ ↦ ScatteredSpace.of_injective OnePoint.coe_injective OnePoint.continuous_coe,
    fun _ ↦ inferInstance⟩

/-- If the one-point compactification of `X` is extremally disconnected, so is `X`, an open
subspace of it. -/
theorem extremallyDisconnected_of_onePoint [ExtremallyDisconnected (OnePoint X)] :
    ExtremallyDisconnected X :=
  ExtremallyDisconnected.of_isOpenEmbedding OnePoint.isOpenEmbedding_coe

/-- If the one-point compactification of `X` is totally path disconnected, so is `X`. -/
theorem totallyPathDisconnectedSpace_of_onePoint
    [TotallyPathDisconnectedSpace (OnePoint X)] : TotallyPathDisconnectedSpace X :=
  .of_injective OnePoint.coe_injective OnePoint.continuous_coe

end TopologyByExample

/-! ### Paracompactness, countable paracompactness and the countable chain condition -/

namespace TopologyByExample

open Set Function Topology

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The one-point compactification of `X` satisfies the countable chain condition if and only if
`X` does: at most one member of a disjoint family contains the point at infinity. -/
theorem ccc_onePoint_iff :
    (∀ S : Set (Set (OnePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  refine ⟨ccc_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe, fun hX S hS hd ↦ ?_⟩
  have hinf : {s ∈ S | (OnePoint.infty : OnePoint X) ∈ s}.Subsingleton :=
    fun s₁ h₁ s₂ h₂ ↦ hd.elim h₁.1 h₂.1 (not_disjoint_iff.2 ⟨_, h₁.2, h₂.2⟩)
  refine ((countable_setOf_preimage_nonempty_of_ccc OnePoint.continuous_coe hX
    (fun s hs ↦ (hS s hs).1) hd).union hinf.countable).mono fun s hs ↦ ?_
  obtain ⟨z, hz⟩ := (hS s hs).2
  induction z using OnePoint.rec with
  | infty => exact Or.inr ⟨hs, hz⟩
  | coe x => exact Or.inl ⟨hs, x, hz⟩

end TopologyByExample

end

end _Consolidated_007
