/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.Compactness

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

## References

The open extension topology is Example 16 of Steen and Seebach, *Counterexamples in Topology*.

## Tags

open extension, particular point, adjoining a point

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

/-- A union of two sequentially compact sets is sequentially compact. -/
theorem IsSeqCompact.union {X : Type*} [TopologicalSpace X] {s t : Set X} (hs : IsSeqCompact s)
    (ht : IsSeqCompact t) : IsSeqCompact (s ∪ t) := by
  intro x hx
  by_cases h : ∃ᶠ n in atTop, x n ∈ s
  · obtain ⟨φ, hφ, hφs⟩ := extraction_of_frequently_atTop h
    obtain ⟨a, ha, ψ, hψ, hlim⟩ := hs hφs
    exact ⟨a, .inl ha, φ ∘ ψ, hφ.comp hψ, hlim⟩
  · have : ∃ᶠ n in atTop, x n ∈ t :=
      (not_frequently.1 h).frequently.mono fun n hn ↦ (hx n).resolve_left hn
    obtain ⟨φ, hφ, hφt⟩ := extraction_of_frequently_atTop this
    obtain ⟨a, ha, ψ, hψ, hlim⟩ := ht hφt
    exact ⟨a, .inr ha, φ ∘ ψ, hφ.comp hψ, hlim⟩

/-- A singleton is sequentially compact. -/
theorem isSeqCompact_singleton {X : Type*} [TopologicalSpace X] {a : X} :
    IsSeqCompact ({a} : Set X) := fun _ hx ↦
  ⟨a, rfl, id, strictMono_id, tendsto_const_nhds.congr fun n ↦ (hx n).symm⟩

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

end TopologyByExample
