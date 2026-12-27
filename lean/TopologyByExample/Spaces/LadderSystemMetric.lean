/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemSubspace

/-!
# Metrizability, meta-Lindelöfness and disjoint tails

In every subspace of a ladder space the three global properties
are equivalent to a single test on the retained tails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Topology TopologicalSpace Space

variable {I N : Type} {A : Data I N} {Y : Set A.Space}

theorem metrizable_subspace_iff :
    MetrizableSpace Y ↔ ∃ f, CutsWithin Y f := by
  have := locallyCountable_subspace Y
  refine ⟨fun _ ↦ cutsWithin_of_collectionwiseHausdorff collectionwiseHausdorff_of_metric,
    fun h ↦ ?_⟩
  obtain ⟨f, hf⟩ := h
  exact hf.pointCountable.metrizable

theorem Separated.metrizable (h : A.Separated (labels Y)) : MetrizableSpace Y :=
  metrizable_subspace_iff.mpr (h.imp fun _ hf ↦ hf.within)

theorem metaLindelof_subspace_iff :
    MetaLindelofSpace Y ↔ MetrizableSpace Y := by
  have := locallyCountable_subspace Y
  exact ⟨fun _ ↦ metrizable_of_countable_charts, fun _ ↦
    (pointCountable_of_metric (X := Y)).metaLindelof⟩

theorem pointCountable_subspace_iff :
    HasPointCountableBase Y ↔ MetrizableSpace Y :=
  ⟨fun h ↦ metaLindelof_subspace_iff.mp h.metaLindelof, fun _ ↦ pointCountable_of_metric⟩

theorem collectionwiseHausdorff_subspace_iff :
    CollectionwiseHausdorffSpace Y ↔ MetrizableSpace Y := by
  have := locallyCountable_subspace Y
  exact collectionwiseHausdorff_iff_metric (isClosed_retained Y) (isDiscrete_retained Y)
    isOpen_singleton_of_not_retained

variable (A)

theorem metrizable_iff : MetrizableSpace A.Space ↔ A.Separated univ := by
  constructor
  · intro _
    obtain ⟨f, hf⟩ := metrizable_subspace_iff.mp
      (inferInstance : MetrizableSpace (univ : Set A.Space))
    refine ⟨f, fun i _ j _ n hn m hm he ↦ ?_⟩
    exact hf i trivial j trivial (node (A.s i n)) trivial (node_mem_basic.mpr ⟨n, hn, rfl⟩)
      (node_mem_basic.mpr ⟨m, hm, he.symm⟩)
  intro h
  have : MetrizableSpace (univ : Set A.Space) := Separated.metrizable (h.mono (subset_univ _))
  exact (Homeomorph.Set.univ A.Space).symm.isEmbedding.metrizableSpace

theorem pointCountable_iff : HasPointCountableBase A.Space ↔ MetrizableSpace A.Space :=
  ⟨fun h ↦ h.metrizable, fun _ ↦ pointCountable_of_metric⟩

theorem metaLindelof_iff : MetaLindelofSpace A.Space ↔ MetrizableSpace A.Space :=
  ⟨fun _ ↦ metrizable_of_countable_charts, fun _ ↦
    (pointCountable_of_metric (X := A.Space)).metaLindelof⟩

theorem collectionwiseHausdorff_iff :
    CollectionwiseHausdorffSpace A.Space ↔ MetrizableSpace A.Space := by
  apply collectionwiseHausdorff_iff_metric A.isClosed_tips A.isDiscrete_tips
  rintro (i | u) h
  · exact (h (A.tip_mem_tips i)).elim
  exact A.isOpen_node u

theorem locallyMetrizable : LocallyMetrizableSpace A.Space := by
  constructor
  intro p
  refine ⟨_, (A.cell_open 0 p).1.mem_nhds (A.cell_open 0 p).2,
    Separated.metrizable ⟨fun _ ↦ 0, ?_⟩⟩
  intro i hi j hj _ _ _ _ _
  cases p with
  | tip a => exact (show i = a from hi).trans (show j = a from hj).symm
  | node u => cases (show (tip i : A.Space) = node u from hi)

end TopologyByExample.LadderSystems.Data
