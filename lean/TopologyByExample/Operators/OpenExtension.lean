/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants

/-!
# The open extension of a space

The *open extension* of a topological space `X` is `X` with one new point `p` adjoined, whose
nonempty open sets are the sets `U ∪ {p}` with `U` open in `X`. Equivalently, a set is open if
its trace on `X` is open in `X` and it contains `p` as soon as it is nonempty.

The new point is open and dense, and `X` sits inside the open extension as a closed subspace (the
complement of the new point). Since every point lies in the closure of the new point, the open
extension of a nonempty space is never T₁, and in particular never Hausdorff.

The open extension has many properties of `X` exactly: it is first countable, second countable,
Lindelöf, compact, σ-compact, countably compact, sequentially compact or weakly locally compact if
and only if `X` is. It is always separable, whatever `X` is, since the new point is dense.

## Main definitions

* `TopologyByExample.OpenExtension X`: the open extension of `X`, with its topology.
* `TopologyByExample.OpenExtension.point`: the new point.
* `TopologyByExample.OpenExtension.some`: the inclusion of `X`, also available as a coercion.

## Main statements

* `TopologyByExample.OpenExtension.isClosedEmbedding_some`: `X` is a closed subspace.
* `TopologyByExample.OpenExtension.isOpen_singleton_point`,
  `TopologyByExample.OpenExtension.dense_singleton_point`: the new point is open and dense.
* `TopologyByExample.OpenExtension.nhds_some`: the neighbourhoods of a point of `X` are the sets
  that contain the new point and whose trace on `X` is a neighbourhood of the point in `X`.
* `TopologyByExample.OpenExtension.not_t2Space`: the open extension of a nonempty space is not
  Hausdorff.
* `TopologyByExample.OpenExtension.firstCountableTopology_iff`,
  `secondCountableTopology_iff`, `lindelofSpace_iff`, `compactSpace_iff`,
  `sigmaCompactSpace_iff`, `countablyCompactSpace_iff`, `seqCompactSpace_iff`,
  `weaklyLocallyCompactSpace_iff`: the properties that the open extension shares with `X`.
* `TopologyByExample.OpenExtension.instPreirreducibleSpace`,
  `TopologyByExample.OpenExtension.ultraconnectedSpace_iff`,
  `TopologyByExample.OpenExtension.scatteredSpace_iff`,
  `TopologyByExample.OpenExtension.not_isMeagre_univ`: the open extension is hyperconnected and of
  second category, and ultraconnected or scattered exactly when the space is.
* `TopologyByExample.OpenExtension.instAlexandrovDiscrete`: the open extension of an Alexandrov
  space is Alexandrov.
* `TopologyByExample.OpenExtension.instFinite`, `instCountable`, `instInfinite`,
  `instUncountable`: the open extension has one point more than `X`.

## Separation axioms

The open extension is T₀ if and only if `X` is (`TopologyByExample.OpenExtension.t0Space_iff`). If
`X` is nonempty it is not R₀ (`TopologyByExample.OpenExtension.not_r0Space`), hence not T₁,
regular, completely regular or perfectly normal; and it is normal if and only if no two disjoint
closed sets of `X` are both nonempty (`TopologyByExample.OpenExtension.normalSpace_iff`), so not
normal when `X` is a T₁ space with two points (`TopologyByExample.OpenExtension.not_normalSpace`).

## Connectedness properties

The open extension of any space is path connected and locally path connected (hence connected and
locally connected), because its new point lies in every nonempty open set
(`TopologyByExample.OpenExtension.instPathPreconnectedSpace`,
`TopologyByExample.OpenExtension.instLocallyPathConnectedSpace`). If `X` is nonempty, the open
extension is not T₁, so not totally disconnected or totally separated, and it is not
zero-dimensional (`TopologyByExample.OpenExtension.not_totallyDisconnectedSpace`, ...).

## References

Steen and Seebach, *Counterexamples in Topology*, Example 12, item 20, where this construction
is called the *closed extension* of `X`; their *open extension* (Example 16, item 8) adjoins a
point whose only open neighbourhood is the whole space (`TopologyByExample.ClosedExtension` here).

## Tags

open extension, particular point, adjoining a point

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The open extension of `X`: `X` with one new point adjoined, whose nonempty open sets are the
open sets of `X` with the new point added. The topology is the instance
`OpenExtension.instTopologicalSpace`. -/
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

/-- The open extension is the inclusion of `X` with the new point inserted. -/
theorem insert_point_range_some : insert point (range (some : X → OpenExtension X)) = univ := by
  rw [range_some, insert_eq, union_compl_self]

/-- The preimage of a set with the new point inserted is the preimage of the set. -/
@[simp]
theorem preimage_some_insert_point (s : Set (OpenExtension X)) :
    some ⁻¹' insert point s = some ⁻¹' s := by
  ext; simp

/-- The trace on `X` of the image of a set of `X` is the set. -/
@[simp]
theorem preimage_some_image_some (s : Set X) : some ⁻¹' (some '' s : Set (OpenExtension X)) = s :=
  some_injective.preimage_image s

variable [TopologicalSpace X]

/-- The topology of the open extension: a set is open if its trace on `X` is open and it contains
the new point whenever it is nonempty. -/
instance instTopologicalSpace : TopologicalSpace (OpenExtension X) where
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
theorem isOpen_iff {s : Set (OpenExtension X)} :
    IsOpen s ↔ IsOpen (some ⁻¹' s) ∧ (s.Nonempty → point ∈ s) :=
  Iff.rfl

/-- A set containing the new point is open if and only if its trace on `X` is open. -/
theorem isOpen_iff_of_point_mem {s : Set (OpenExtension X)} (hs : point ∈ s) :
    IsOpen s ↔ IsOpen (some ⁻¹' s) :=
  ⟨And.left, fun h ↦ ⟨h, fun _ ↦ hs⟩⟩

/-- A nonempty open set contains the new point. -/
theorem point_mem_of_isOpen {s : Set (OpenExtension X)} (hs : IsOpen s) (hne : s.Nonempty) :
    point ∈ s :=
  hs.2 hne

/-- An open set of `X` with the new point added is open. -/
theorem isOpen_insert_point_image {U : Set X} (hU : IsOpen U) :
    IsOpen (insert point (some '' U)) :=
  (isOpen_iff_of_point_mem (mem_insert _ _)).2 (by simpa using hU)

/-- The new point is open. -/
theorem isOpen_singleton_point : IsOpen ({point} : Set (OpenExtension X)) := by
  simpa using isOpen_insert_point_image (X := X) isOpen_empty

/-- The neighbourhoods of the new point are the sets containing it. -/
theorem nhds_point : 𝓝 (point : OpenExtension X) = pure point :=
  (isOpen_singleton_iff_nhds_eq_pure _).1 isOpen_singleton_point

/-- The inclusion of `X` in its open extension is continuous. -/
theorem continuous_some : Continuous (some : X → OpenExtension X) :=
  ⟨fun _ hs ↦ hs.1⟩

/-- `X` is a subspace of its open extension. -/
theorem isEmbedding_some : IsEmbedding (some : X → OpenExtension X) := by
  refine ⟨⟨?_⟩, some_injective⟩
  ext U
  refine ⟨fun hU ↦ ⟨_, isOpen_insert_point_image hU, by simp⟩, ?_⟩
  rintro ⟨s, hs, rfl⟩
  exact hs.1

/-- The points of `X` form a closed set. -/
theorem isClosed_range_some : IsClosed (range (some : X → OpenExtension X)) := by
  rw [range_some, isClosed_compl_iff]
  exact isOpen_singleton_point

/-- `X` is a closed subspace of its open extension. -/
theorem isClosedEmbedding_some : IsClosedEmbedding (some : X → OpenExtension X) :=
  ⟨isEmbedding_some, isClosed_range_some⟩

/-- Every nonempty open set contains the new point. -/
theorem dense_singleton_point : Dense ({point} : Set (OpenExtension X)) :=
  dense_iff_inter_open.2 fun _ hU hne ↦ ⟨point, point_mem_of_isOpen hU hne, rfl⟩

/-- Every point lies in the closure of the new point. -/
theorem closure_singleton_point : closure ({point} : Set (OpenExtension X)) = univ :=
  dense_singleton_point.closure_eq

/-- The new point specializes to every point. -/
theorem point_specializes (z : OpenExtension X) : (point : OpenExtension X) ⤳ z :=
  specializes_iff_mem_closure.2 ((closure_singleton_point (X := X)).symm ▸ mem_univ z)

/-- A set is a neighbourhood of a point of `X` in the open extension if and only if it contains
the new point and its trace on `X` is a neighbourhood of the point. -/
theorem mem_nhds_some {x : X} {s : Set (OpenExtension X)} :
    s ∈ 𝓝 (x : OpenExtension X) ↔ some ⁻¹' s ∈ 𝓝 x ∧ point ∈ s := by
  refine ⟨fun hs ↦ ⟨continuous_some.continuousAt hs, ?_⟩, fun ⟨hs, hp⟩ ↦ ?_⟩
  · obtain ⟨t, hts, ht, hxt⟩ := mem_nhds_iff.1 hs
    exact hts (point_mem_of_isOpen ht ⟨_, hxt⟩)
  · obtain ⟨U, hUs, hU, hxU⟩ := mem_nhds_iff.1 hs
    refine mem_nhds_iff.2 ⟨_, ?_, isOpen_insert_point_image hU, mem_insert_of_mem _ ⟨x, hxU, rfl⟩⟩
    exact insert_subset hp (image_subset_iff.2 hUs)

/-- The neighbourhood filter of a point of `X` in its open extension. -/
theorem nhds_some (x : X) : 𝓝 (x : OpenExtension X) = map some (𝓝 x) ⊔ pure point := by
  ext s
  rw [mem_nhds_some, mem_sup, mem_map, mem_pure]

/-- The open extension of a nonempty space is not T₁. -/
theorem not_t1Space [Nonempty X] : ¬T1Space (OpenExtension X) := fun _ ↦
  point_ne_some (Classical.arbitrary X) (point_specializes (X := X) _).eq

/-- The open extension of a nonempty space is not Hausdorff. -/
theorem not_t2Space [Nonempty X] : ¬T2Space (OpenExtension X) := fun _ ↦
  not_t1Space (X := X) inferInstance

/-! ### Properties shared with `X` -/

/-- The open extension of any space is separable: the new point is dense. -/
instance : SeparableSpace (OpenExtension X) :=
  ⟨⟨{point}, countable_singleton _, dense_singleton_point⟩⟩

/-- The open extension of a first countable space is first countable. -/
instance [FirstCountableTopology X] : FirstCountableTopology (OpenExtension X) where
  nhds_generated_countable
    | .point => by rw [nhds_point]; infer_instance
    | (x : X) => by rw [nhds_some]; infer_instance

/-- The open extension of `X` is first countable if and only if `X` is. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (OpenExtension X) ↔ FirstCountableTopology X :=
  ⟨fun _ ↦ isEmbedding_some.firstCountableTopology, fun _ ↦ inferInstance⟩

/-- The open extension of a second countable space is second countable. -/
instance [SecondCountableTopology X] : SecondCountableTopology (OpenExtension X) := by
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

/-- The open extension of `X` is second countable if and only if `X` is. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (OpenExtension X) ↔ SecondCountableTopology X :=
  ⟨fun _ ↦ isEmbedding_some.isInducing.secondCountableTopology, fun _ ↦ inferInstance⟩

/-- The open extension of a Lindelöf space is Lindelöf. -/
instance [LindelofSpace X] : LindelofSpace (OpenExtension X) := by
  rw [← isLindelof_univ_iff, ← insert_point_range_some]
  exact (isLindelof_range continuous_some).insert _

/-- The open extension of `X` is Lindelöf if and only if `X` is. -/
theorem lindelofSpace_iff : LindelofSpace (OpenExtension X) ↔ LindelofSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.LindelofSpace, fun _ ↦ inferInstance⟩

/-- The open extension of a compact space is compact. -/
instance [CompactSpace X] : CompactSpace (OpenExtension X) := by
  rw [← isCompact_univ_iff, ← insert_point_range_some]
  exact (isCompact_range continuous_some).insert _

/-- The open extension of `X` is compact if and only if `X` is. -/
theorem compactSpace_iff : CompactSpace (OpenExtension X) ↔ CompactSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.compactSpace, fun _ ↦ inferInstance⟩

/-- The open extension of a σ-compact space is σ-compact. -/
instance [SigmaCompactSpace X] : SigmaCompactSpace (OpenExtension X) := by
  refine ⟨⟨fun n ↦ insert point (some '' compactCovering X n),
    fun n ↦ ((isCompact_compactCovering X n).image continuous_some).insert _, ?_⟩⟩
  refine eq_univ_of_forall fun z ↦ ?_
  cases z with
  | point => exact mem_iUnion.2 ⟨0, mem_insert _ _⟩
  | coe x =>
    obtain ⟨n, hn⟩ := mem_iUnion.1 (iUnion_compactCovering X ▸ mem_univ x)
    exact mem_iUnion.2 ⟨n, mem_insert_of_mem _ ⟨x, hn, rfl⟩⟩

/-- The open extension of `X` is σ-compact if and only if `X` is. -/
theorem sigmaCompactSpace_iff : SigmaCompactSpace (OpenExtension X) ↔ SigmaCompactSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.sigmaCompactSpace, fun _ ↦ inferInstance⟩

/-- The open extension of a countably compact space is countably compact. -/
instance [CountablyCompactSpace X] : CountablyCompactSpace (OpenExtension X) := by
  rw [← isCountablyCompact_univ_iff, ← insert_point_range_some, insert_eq, ← image_univ]
  exact isCountablyCompact_singleton.union
    ((isCountablyCompact_univ_iff.2 ‹_›).image continuous_some)

/-- The open extension of `X` is countably compact if and only if `X` is. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (OpenExtension X) ↔ CountablyCompactSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.countablyCompactSpace, fun _ ↦ inferInstance⟩

/-- The open extension of a sequentially compact space is sequentially compact. -/
instance [SeqCompactSpace X] : SeqCompactSpace (OpenExtension X) := by
  rw [← isSeqCompact_univ_iff, ← insert_point_range_some, insert_eq, ← image_univ]
  exact isSeqCompact_singleton.union
    ((isSeqCompact_univ_iff.2 ‹_›).image continuous_some.seqContinuous)

/-- The open extension of `X` is sequentially compact if and only if `X` is. -/
theorem seqCompactSpace_iff : SeqCompactSpace (OpenExtension X) ↔ SeqCompactSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.seqCompactSpace, fun _ ↦ inferInstance⟩

/-- The open extension of a weakly locally compact space is weakly locally compact. -/
instance [WeaklyLocallyCompactSpace X] : WeaklyLocallyCompactSpace (OpenExtension X) where
  exists_compact_mem_nhds
    | .point => ⟨{point}, isCompact_singleton, isOpen_singleton_point.mem_nhds rfl⟩
    | (x : X) => by
      obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
      refine ⟨insert point (some '' K), (hK.image continuous_some).insert _,
        mem_nhds_some.2 ⟨?_, mem_insert _ _⟩⟩
      simpa using hKx

/-- The open extension of `X` is weakly locally compact if and only if `X` is. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (OpenExtension X) ↔ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ isClosedEmbedding_some.weaklyLocallyCompactSpace, fun _ ↦ inferInstance⟩

end OpenExtension

/-! ### Separation axioms -/

namespace OpenExtension

variable {X : Type*} [TopologicalSpace X]

/-- A point of `X` does not specialize to the new point of the open extension, which is open. -/
theorem not_some_specializes_point (x : X) : ¬(x : OpenExtension X) ⤳ point := fun h ↦
  some_ne_point x (h.mem_open isOpen_singleton_point rfl)

/-- The open extension is T₀ if `X` is. -/
instance [T0Space X] : T0Space (OpenExtension X) := by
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

/-- The open extension is T₀ if and only if `X` is. -/
theorem t0Space_iff : T0Space (OpenExtension X) ↔ T0Space X :=
  ⟨fun _ ↦ isEmbedding_some.t0Space, fun _ ↦ inferInstance⟩

/-- The open extension of a nonempty space is not R₀: the new point specializes to every point,
but no point of `X` specializes to the new point. -/
theorem not_r0Space [Nonempty X] : ¬R0Space (OpenExtension X) := fun _ ↦
  not_some_specializes_point (Classical.arbitrary X) (point_specializes _).symm

/-- The open extension of a nonempty space is not regular. -/
theorem not_regularSpace [Nonempty X] : ¬RegularSpace (OpenExtension X) := fun _ ↦
  not_r0Space (X := X) inferInstance

/-- The open extension of a nonempty space is not perfectly normal. -/
theorem not_perfectlyNormalSpace [Nonempty X] : ¬PerfectlyNormalSpace (OpenExtension X) :=
  fun _ ↦ not_r0Space (X := X) inferInstance

/-- A closed set of the open extension that contains the new point is everything. -/
theorem eq_univ_of_isClosed_of_point_mem {s : Set (OpenExtension X)} (hs : IsClosed s)
    (h : point ∈ s) : s = univ := by
  have : closure ({point} : Set (OpenExtension X)) ⊆ s :=
    closure_minimal (singleton_subset_iff.2 h) hs
  rwa [closure_singleton_point, univ_subset_iff] at this

/-- The open extension of `X` is normal if and only if no two disjoint closed sets of `X` are
both nonempty: two nonempty open sets of the open extension always meet at the new point. -/
theorem normalSpace_iff : NormalSpace (OpenExtension X) ↔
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
    have hsub {u : Set (OpenExtension X)} (hu : point ∉ u) : u = some '' (some ⁻¹' u) := by
      rw [image_preimage_eq_inter_range, range_some, inter_eq_left.2]
      exact fun z hz hzp ↦ hu (mem_singleton_iff.1 hzp ▸ hz)
    rcases h _ _ (hs.preimage continuous_some) (ht.preimage continuous_some)
      (hst.preimage some) with h' | h'
    · rw [hsub hps, h', image_empty]
      exact SeparatedNhds.empty_left _
    · rw [hsub hpt, h', image_empty]
      exact SeparatedNhds.empty_right _

/-- The open extension of a T₁ space with two distinct points is not normal. -/
theorem not_normalSpace [T1Space X] [Nontrivial X] : ¬NormalSpace (OpenExtension X) := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  intro h
  rcases normalSpace_iff.1 h {x} {y} isClosed_singleton isClosed_singleton
    (disjoint_singleton.2 hxy) with h' | h' <;> exact (singleton_nonempty _).ne_empty h'

end OpenExtension

/-! ### Connectedness properties -/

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

end TopologyByExample

/-! ### Complete metrizability and second category -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace OpenExtension

/-- The new point of the open extension is isolated. -/
instance hasIsolatedPoint : HasIsolatedPoint (OpenExtension X) :=
  ⟨⟨point, isOpen_singleton_point⟩⟩

/-- The open extension of any space is of second category in itself: its new point is
isolated. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set (OpenExtension X)) :=
  not_isMeagre_univ_of_hasIsolatedPoint

end OpenExtension

end TopologyByExample

/-! ### Hyperconnectedness, ultraconnectedness and strong connectedness -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### The open extension -/

namespace OpenExtension

/-- The open extension of any space is hyperconnected: every nonempty open set contains the new
point. -/
instance instPreirreducibleSpace : PreirreducibleSpace (OpenExtension X) :=
  .of_forall_nonempty_inter fun _ _ hU hV hUne hVne ↦
    ⟨point, point_mem_of_isOpen hU hUne, point_mem_of_isOpen hV hVne⟩

/-- The open extension of `X` is ultraconnected if and only if `X` is. A point of `X` specialises
in the open extension only to points of `X`, exactly as in `X`; the new point specialises to every
point. -/
theorem ultraconnectedSpace_iff :
    UltraconnectedSpace (OpenExtension X) ↔ UltraconnectedSpace X := by
  refine ⟨fun _ ↦ ultraconnectedSpace_iff_exists_specializes.2 fun x y ↦ ?_,
    fun _ ↦ ultraconnectedSpace_iff_exists_specializes.2 fun z w ↦ ?_⟩
  · obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes (x : OpenExtension X) y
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

end OpenExtension

end TopologyByExample

/-! ### Discreteness, scatteredness, extremal disconnectedness and total path disconnectedness -/

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace OpenExtension

/-- The open extension of a scattered space is scattered: the new point is isolated, and a set
missing it lies in the subspace `X`. -/
instance [ScatteredSpace X] : ScatteredSpace (OpenExtension X) := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases hp : point ∈ s
  · exact ⟨_, hp, {point}, isOpen_singleton_point.mem_nhds rfl, inter_subset_left⟩
  · refine ScatteredSpace.exists_isolated_of_isEmbedding isEmbedding_some (fun z hz ↦ ?_) hs
    rw [range_some]
    rintro rfl
    exact hp hz

/-- The open extension of `X` is scattered if and only if `X` is. -/
theorem scatteredSpace_iff : ScatteredSpace (OpenExtension X) ↔ ScatteredSpace X :=
  ⟨fun _ ↦ ScatteredSpace.of_injective some_injective continuous_some, fun _ ↦ inferInstance⟩

end OpenExtension

end TopologyByExample

/-! ### Counting the points, and Alexandrov spaces -/

namespace TopologyByExample

open Set

namespace OpenExtension

/-! ### Counting the points -/

section Counting

variable {X : Type*}

/-- The open extension of a finite set is finite. -/
instance instFinite [Finite X] : Finite (OpenExtension X) :=
  inferInstanceAs (Finite (Option X))

/-- The open extension of a countable set is countable. -/
instance instCountable [Countable X] : Countable (OpenExtension X) :=
  inferInstanceAs (Countable (Option X))

/-- The open extension of an infinite set is infinite. -/
instance instInfinite [Infinite X] : Infinite (OpenExtension X) :=
  inferInstanceAs (Infinite (Option X))

/-- The open extension of an uncountable set is uncountable. -/
instance instUncountable [Uncountable X] : Uncountable (OpenExtension X) :=
  inferInstanceAs (Uncountable (Option X))

end Counting

section Alexandrov

variable {X : Type*} [TopologicalSpace X]

/-! ### Alexandrov spaces -/

/-- The open extension of an Alexandrov space is Alexandrov: an intersection of open sets has an
open trace on `X`, and if it is nonempty, each of the sets is nonempty and so contains the new
point. -/
instance instAlexandrovDiscrete [AlexandrovDiscrete X] : AlexandrovDiscrete (OpenExtension X) where
  isOpen_sInter S hS := by
    refine ⟨?_, fun ⟨z, hz⟩ s hs ↦ point_mem_of_isOpen (hS s hs) ⟨z, hz s hs⟩⟩
    rw [preimage_sInter]
    exact isOpen_iInter₂ fun s hs ↦ (hS s hs).1

end Alexandrov

end OpenExtension

end TopologyByExample
