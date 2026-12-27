/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinBasis
public import TopologyByExample.Spaces.TwinPatchHereditary

/-!
# Inherited properties of the retained subspace

Only the compactness assertions require extra care when deleting
upper points. The coordinate and smallness properties survive.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins.Data

open Set Topology TopologicalSpace Filter TwinPatches

variable (D : Data)

theorem diagonal : IsGδ (Set.diagonal D.Space) :=
  Subspaces.gdeltaDiagonal IsEmbedding.subtypeVal D.system.diagonal

theorem locally_metrizable : LocallyMetrizableSpace D.Space := by
  have := D.system.locally_metrizable
  exact LocallyMetrizableSpace.of_embedding IsEmbedding.subtypeVal

theorem hereditary_realcompact : HereditarilyRealcompactSpace D.Space := by
  have := D.clopen_basis
  exact hereditaryRealcompact_of_countable_fibres D.continuous_code
    (fun y ↦ D.countable_preimage (countable_singleton y))

theorem scattered : ScatteredSpace D.Space := by
  constructor
  intro S hs
  have hp : Preperfect (Subtype.val '' S) := by
    apply preperfect_iff_nhds.mpr
    rintro _ ⟨x, hx, rfl⟩ U hu
    obtain ⟨y, ⟨hy, hy'⟩, hn⟩ := preperfect_iff_nhds.mp hs x hx _
      (continuous_subtypeVal.continuousAt hu)
    exact ⟨_, ⟨hy, ⟨y, hy', rfl⟩⟩, fun e ↦ hn (Subtype.ext e)⟩
  exact image_eq_empty.mp (D.system.scattered.eq_empty_of_preperfect _ hp)

theorem not_lindelof : ¬LindelofSpace D.Space := by
  intro h
  obtain ⟨s, hs, ht⟩ := isLindelof_univ.elim_countable_subcover
    (fun i ↦ (Subtype.val : D.Space → D.system.Space) ⁻¹' D.system.sheet i)
    (fun i ↦ (D.system.open_sheet i).preimage continuous_subtypeVal)
    (fun x _ ↦ mem_iUnion.mpr ⟨x.val.val, D.system.sheet_mem _⟩)
  apply D.uncountable
  refine (hs.biUnion fun i _ ↦ D.system.sheet_countable i).mono ?_
  intro x hx
  obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp (ht (mem_univ (⟨x, hx⟩ : D.Space)))
  exact mem_iUnion₂.mpr ⟨i, hi, hh⟩

end TopologyByExample.IsolatedTwins.Data
