/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoubleLayerCompact
public import TopologyByExample.Theorems.DoubleLayerRegular
public import TopologyByExample.Theorems.PrivateConvergence
public import TopologyByExample.Theorems.PrivatePaths
public import TopologyByExample.Spaces.PrivateFiniteLower

/-!
# Two sheets of finite lower hyperspaces

The singleton embedding followed by the private extension embeds every
space as a closed subspace of a semiregular space. The double layer
retains local compactness and coherence, even for nonsequential spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology TopologicalSpace Set

namespace TopologyByExample

/-- Attach one point of each sheet to each point of the original space. -/
def lowerMap {X : Type*} (x : X) : PrivateExtension (FiniteLower X) :=
  PrivateExtension.base (FiniteLower.one x)

/-- The double layer on the private extension of a finite lower hyperspace. -/
abbrev DoubleLower (X : Type*) := DoubleLayer (lowerMap (X := X))

namespace DoubleLower

variable {X : Type*} [TopologicalSpace X]

theorem lower_embedding : IsEmbedding (lowerMap (X := X)) :=
  PrivateExtension.embedding.isEmbedding.comp FiniteLower.embedding

theorem semiregular : SemiregularSpace (DoubleLower X) :=
  DoubleLayer.semiregular lower_embedding

theorem coherent [CoherentSpace X] : CoherentSpace (DoubleLower X) := by
  have : CoherentSpace (PrivateExtension (FiniteLower X)) := PrivateFiniteLower.coherent
  exact DoubleLayer.coherent lower_embedding.continuous

theorem compact [CompactSpace X] : CompactSpace (DoubleLower X) := by
  have : CompactSpace (PrivateExtension (FiniteLower X)) :=
    PrivateExtension.compact_iff.mpr inferInstance
  exact DoubleLayer.compact _

theorem locallyCompact [LocallyCompactSpace X] : LocallyCompactSpace (DoubleLower X) := by
  have : LocallyCompactSpace (PrivateExtension (FiniteLower X)) :=
    PrivateExtension.locallyCompact_iff.mpr inferInstance
  exact DoubleLayer.locallyCompact lower_embedding.continuous

theorem sequential_of_extension [SequentialSpace (DoubleLower X)] : SequentialSpace X :=
  PointExtension.sequential_closed (DoubleLayer.embedding lowerMap)

open DoubleLayer

private theorem attach (i : Bool) (x : X) :
    sheet (f := lowerMap) i (lowerMap x) ⤳ base x :=
  specializes_iff_forall_open.mpr fun _ ho h ↦ ho.2.2 x h i

private theorem joined_base {U : Set (DoubleLower X)} (hu : IsOpen U) {x y : X}
    (hx : base x ∈ U) (hy : base y ∈ U) : JoinedIn U (base x) (base y) := by
  classical
  let g : FiniteLower X → DoubleLower X := sheet true ∘ PrivateExtension.base
  have hg : Continuous g :=
    (sheetEmbedding lowerMap true).continuous.comp PrivateExtension.embedding.continuous
  let z := FiniteLower.join (FiniteLower.one x, FiniteLower.one y)
  have hl : g z ⤳ base x :=
    ((specLE_iff_specializes.mp (FiniteLower.upward
      (show (FiniteLower.one x).val ⊆ z.val from Finset.subset_union_left))).map hg).trans
      (attach true x)
  have hr : g z ⤳ base y :=
    ((specLE_iff_specializes.mp (FiniteLower.upward
      (show (FiniteLower.one y).val ⊆ z.val from Finset.subset_union_right))).map hg).trans
      (attach true y)
  have hz := hl.mem_open hu hx
  exact (hl.joinedIn hz hx).symm.trans (hr.joinedIn hz hy)

/-- Open path components are open even when the base is disconnected. -/
theorem locallyPathConnected : LocallyPathConnectedSpace (DoubleLower X) := by
  have : LocallyPathConnectedSpace (PrivateExtension (FiniteLower X)) :=
    PrivateExtension.locallyPathConnected_iff.mpr inferInstance
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun a U hu ↦
    ⟨isOpen_iff_mem_nhds.mpr ?_, fun i ↦ isOpen_iff_mem_nhds.mpr ?_, ?_⟩
  · intro x hx
    have h : JoinedIn U a (base x) := hx
    exact Filter.mem_of_superset (hu.1.mem_nhds h.target_mem) fun _ hy ↦
      h.trans (joined_base hu h.target_mem hy)
  · intro y hy
    have h : JoinedIn U a (sheet i y) := hy
    have hm : y ∈ sheet i ⁻¹' U := h.target_mem
    refine Filter.mem_of_superset (((hu.2.1 i).pathComponentIn y).mem_nhds
      (mem_pathComponentIn_self hm)) fun z hz ↦ ?_
    have hj : JoinedIn (sheet i ⁻¹' U) y z := hz
    exact h.trans ((hj.map (sheetEmbedding _ _).continuous.continuousOn).mono
      (image_preimage_subset _ _))
  intro x hx i
  have h : JoinedIn U a (base x) := hx
  exact h.trans ((attach i x).joinedIn (hu.2.2 x h.target_mem i) h.target_mem).symm

end DoubleLower

end TopologyByExample
