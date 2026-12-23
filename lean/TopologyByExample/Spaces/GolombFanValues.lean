/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GolombFan
public import TopologyByExample.Theorems.LeafBundle029
public import TopologyByExample.Theorems.SeparationVariants

/-!
# Values of the Golomb fan

The Golomb fan contains the square of the Golomb space as an open subspace. So it inherits the
failure of the Urysohn property and of local connectedness, and it contains disjoint connected
sets with more than one point.

## Main results

* `TopologyByExample.GolombFan.not_t25Space`
* `TopologyByExample.GolombFan.not_locallyConnectedSpace`
* `TopologyByExample.GolombFan.not_biconnectedSpace`,
  `TopologyByExample.GolombFan.not_hasDispersionPoint`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GolombFan

private theorem isOpenEmbedding_old : IsOpenEmbedding Space.old :=
  .of_continuous_injective_isOpenMap cont_old (fun _ _ h ↦ Space.old.inj h) open_old

/-- The Golomb fan is not a Urysohn space. -/
theorem not_t25Space : ¬T25Space Space := fun _ ↦ by
  obtain ⟨a⟩ : Nonempty GolombSpace := inferInstance
  have : T25Space Plane := isOpenEmbedding_old.isEmbedding.t25Space
  exact GolombSpace.not_t25Space (isEmbedding_prodMkLeft a).t25Space

/-- The Golomb fan is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space := fun _ ↦ by
  obtain ⟨a⟩ : Nonempty GolombSpace := inferInstance
  have : LocallyConnectedSpace Plane := isOpenEmbedding_old.locallyConnectedSpace
  refine GolombSpace.not_locallyConnectedSpace
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hU ↦ ?_)
  obtain ⟨V, hV, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    ‹LocallyConnectedSpace Plane› (x, a) _ (continuous_fst.continuousAt.preimage_mem_nhds hU)
  exact ⟨Prod.fst '' V, image_subset_iff.mpr hV, isOpenMap_fst _ hVo, ⟨_, hxV, rfl⟩,
    hVc.image _ continuous_fst.continuousOn⟩

private theorem exists_pair_golomb : ∃ a b : GolombSpace, a ≠ b :=
  have : Infinite GolombSpace := inferInstanceAs (Infinite ℕ+)
  exists_pair_ne GolombSpace

/-- The copy in the fan of a vertical line of the plane. -/
private def line (a : GolombSpace) : Set Space := range fun y ↦ Space.old (a, y)

private theorem isPreconnected_line (a : GolombSpace) : IsPreconnected (line a) :=
  isPreconnected_range (cont_old.comp (by fun_prop))

private theorem not_subsingleton_line (a : GolombSpace) : ¬(line a).Subsingleton := fun h ↦ by
  obtain ⟨x, y, hxy⟩ := exists_pair_golomb
  exact hxy (congrArg Prod.snd (Space.old.inj (h ⟨x, rfl⟩ ⟨y, rfl⟩)))

private theorem disjoint_line {a b : GolombSpace} (h : a ≠ b) : Disjoint (line a) (line b) := by
  refine disjoint_left.mpr ?_
  rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
  exact h (congrArg Prod.fst (Space.old.inj hy)).symm

/-- The Golomb fan is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace Space := fun _ ↦ by
  obtain ⟨a, b, hab⟩ := exists_pair_golomb
  exact (BiconnectedSpace.subsingleton_or_subsingleton (isPreconnected_line a)
    (isPreconnected_line b) (disjoint_line hab)).elim (not_subsingleton_line a)
    (not_subsingleton_line b)

/-- The Golomb fan has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint Space := fun _ ↦
  not_biconnectedSpace inferInstance

end TopologyByExample.GolombFan
