/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemCountableCharts
public import TopologyByExample.Theorems.Collectionwise

/-!
# Expansions of all nonisolated points

Use a countable neighbourhood basis inside each member of an
expansion, and singletons elsewhere. Each point meets the basis
of at most one expanded point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X]

theorem locallyCountable_subspace [LocallyCountableSpace X] (Y : Set X) :
    LocallyCountableSpace Y := by
  constructor
  intro y
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out y.val
  exact ⟨Subtype.val ⁻¹' U, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu,
    hc.preimage Subtype.val_injective⟩

theorem pointCountable_of_expansion [FirstCountableTopology X] {D : Set X}
    (hi : ∀ x ∉ D, IsOpen ({x} : Set X))
    (U : D → Set X) (hu : ∀ d, IsOpen (U d)) (hm : ∀ d, d.val ∈ U d)
    (hd : Pairwise fun d e ↦ Disjoint (U d) (U e)) : HasPointCountableBase X := by
  choose V hv hb using fun x : D ↦ (nhds_basis_opens x.val).exists_antitone_subbasis
  let B (d : D) := range fun n ↦ U d ∩ V d n
  let S := (fun x ↦ ({x} : Set X)) '' Dᶜ
  refine ⟨S ∪ ⋃ d, B d, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro W (⟨x, hx, rfl⟩ | hW)
    · exact hi x hx
    obtain ⟨d, n, rfl⟩ := mem_iUnion.mp hW
    exact (hu d).inter (hv d n).2
  · intro x W hx hw
    by_cases he : x ∈ D
    · let d : D := ⟨x, he⟩
      obtain ⟨n, _, hn⟩ := (hb d).toHasBasis.mem_iff.mp (hw.mem_nhds hx)
      exact ⟨_, Or.inr (mem_iUnion.mpr ⟨d, mem_range_self n⟩),
        ⟨hm d, (hv d n).1⟩, inter_subset_right.trans hn⟩
    exact ⟨{x}, Or.inl (mem_image_of_mem _ he), rfl, singleton_subset_iff.mpr hx⟩
  intro x
  have hs : {d | x ∈ U d}.Subsingleton :=
    fun _ h _ h' ↦ Classical.byContradiction fun hne ↦ disjoint_left.mp (hd hne) h h'
  refine ((hs.countable.biUnion (t := fun d _ ↦ B d)
    fun _ _ ↦ countable_range _).insert {x}).mono ?_
  rintro W ⟨⟨y, _, rfl⟩ | hW, hx⟩
  · rw [mem_singleton_iff.mp hx]
    exact mem_insert _ _
  obtain ⟨d, n, rfl⟩ := mem_iUnion.mp hW
  exact Or.inr (mem_iUnion₂.mpr ⟨d, hx.1, mem_range_self n⟩)

theorem collectionwiseHausdorff_of_metric [MetrizableSpace X] :
    CollectionwiseHausdorffSpace X := by
  have := monotoneNormal_of_metrizable (X := X)
  have := collectionwise_of_monotoneNormal (X := X)
  exact collectionwiseHausdorff_of_collectionwise

theorem collectionwiseHausdorff_iff_metric [LocallyCountableSpace X]
    [FirstCountableTopology X] [RegularSpace X] [T0Space X] {D : Set X}
    (hc : IsClosed D) (hd : IsDiscrete D) (hi : ∀ x ∉ D, IsOpen ({x} : Set X)) :
    CollectionwiseHausdorffSpace X ↔ MetrizableSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ collectionwiseHausdorff_of_metric⟩
  obtain ⟨U, hu, hm, h'⟩ := h.expand D hc hd
  exact (pointCountable_of_expansion hi U hu hm h').metrizable

end TopologyByExample.LadderSystems
