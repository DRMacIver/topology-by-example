/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceOrdinal
public import TopologyByExample.Spaces.CompactTraceAccumulation
public import TopologyByExample.Spaces.MooreTraceInterval
public import TopologyByExample.Spaces.MooreTraceBasis

/-!
# Local structure of ordinal trace extensions

The lifted compact-open base has countable members, so Lindelöf
subspaces are countable. The old nonseparable space obstructs any metric.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces.OrdinalData

open Set Topology TopologicalSpace Filter Cardinal MooreTraces MooreTraces.Data
  MooreTraces.Data.Space

variable (M : OrdinalData)

theorem compact_basis : PrespectralSpace M.Space := by
  refine PrespectralSpace.of_isTopologicalBasis
    (liftBasis (M := M.data) (Subset.refl M.data.base) M.data.basis) ?_
  rintro _ (⟨p, rfl⟩ | ⟨n, rfl⟩)
  · exact compact_patch (M.compact_basic p.1) p.2
  exact isCompact_singleton

theorem clopen_basis : ZeroDimensionalSpace M.Space := by
  have := M.compact_basis
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_ PrespectralSpace.isTopologicalBasis
  exact fun _ h ↦ ⟨h.2.isClosed, h.1⟩

theorem patch_countable (i : M.data.base) (k : ℕ) : (M.data.patch i k).Countable := by
  have hc := M.patches.compact_countable (M.compact_basic i)
  refine ((hc.image old).union (countable_range added)).mono ?_
  rintro (x | n) hp
  · exact Or.inl ⟨x, hp, rfl⟩
  exact Or.inr (mem_range_self n)

theorem locally_countable : LocallyCountableSpace M.Space := by
  constructor
  rintro (x | n)
  · obtain ⟨U, hu, hx, _⟩ := M.data.basis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    let i : M.data.base := ⟨U, hu⟩
    exact ⟨_, (M.data.patch_open i 0).mem_nhds (old_patch.mpr hx), M.patch_countable i 0⟩
  exact ⟨_, (M.data.singleton_open n).mem_nhds rfl, countable_singleton _⟩

theorem lindelof_iff (S : Set M.Space) : LindelofSpace S ↔ S.Countable := by
  have := M.locally_countable
  have : LocallyCountableSpace S := .of_embedding IsEmbedding.subtypeVal
  exact ⟨fun _ ↦ countable_coe_iff.mp LocallyCountableSpace.countable, fun h ↦ by
    have := h.to_subtype
    infer_instance⟩

theorem cardinality : #M.Space = ℵ₁ := by
  rw [M.data.size, M.patches.cardinality,
    add_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le]

theorem weight : ∃ B : Set (Set M.Space), IsTopologicalBasis B ∧ #B ≤ ℵ₁ :=
  (M.data.weight_iff aleph0_lt_aleph_one.le).mpr ⟨_, M.patches.basis, M.patches.base_size⟩

theorem noncompact : ¬CompactSpace M.Space :=
  fun _ ↦ M.patches.noncompact M.data.embedding.compactSpace

theorem not_metrizable : ¬MetrizableSpace M.Space :=
  M.data.not_metrizable fun _ ↦ M.patches.not_separable inferInstance

theorem scattered : ScatteredSpace M.Space :=
  M.data.scattered_iff.mpr M.patches.scattered

end TopologyByExample.CompactTraces.OrdinalData
