/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinBasic
public import TopologyByExample.Spaces.TwinPatchCarrier

/-!
# Tracing clopen cuts on the retained subspace

Each cut restricts to a clopen neighbourhood. Singleton patches
at the extra codes are not needed for the local description.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins.Data

open Set Filter Topology TopologicalSpace TwinPatches

variable (D : Data)

/-- The basic neighbourhood at a retained point. -/
def cut (x : D.Space) (n : ℕ) : Set D.Space :=
  Subtype.val ⁻¹' D.system.cut x.val.val n

theorem cut_mem (x : D.Space) (n : ℕ) : x ∈ D.cut x n := D.system.cut_mem _ _

theorem cut_clopen (x : D.Space) (n : ℕ) : IsClopen (D.cut x n) :=
  (show IsClopen (D.system.cut x.val.val n) from
    ⟨(D.system.cut_compact _ _).isClosed, D.system.open_cut _ _⟩).preimage continuous_subtypeVal

theorem cut_basis (x : D.Space) : (𝓝 x).HasBasis (fun _ ↦ True) (D.cut x) := by
  rw [nhds_subtype D.region]
  exact (D.system.basis x.val.val).comap Subtype.val

theorem clopen_basis : ZeroDimensionalSpace D.Space := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (IsInducing.subtypeVal.isTopologicalBasis D.system.cuts_basis)
  rintro _ ⟨_, ⟨⟨x, n⟩, rfl⟩, rfl⟩
  exact (show IsClopen (D.system.cut x n) from
    ⟨(D.system.cut_compact _ _).isClosed, D.system.open_cut _ _⟩).preimage continuous_subtypeVal

theorem compact_basis (h : IsOpen D.region) : PrespectralSpace D.Space := by
  have := D.system.compact_basis
  exact h.isOpenEmbedding_subtypeVal.prespectralSpace

theorem compact_countable {K : Set D.Space} (h : IsCompact K) : K.Countable :=
  countable_of_injective_of_countable_image Subtype.val_injective.injOn
    (D.system.compact_countable (h.image continuous_subtypeVal))

theorem locally_compact (h : IsOpen D.region) : LocallyCompactSpace D.Space :=
  h.locallyCompactSpace

theorem locally_countable : LocallyCountableSpace D.Space := by
  constructor
  intro x
  refine ⟨D.cut x 0, (D.cut_clopen _ _).2.mem_nhds (D.cut_mem _ _), ?_⟩
  exact ((D.system.sheet_countable x.val.val).preimage Subtype.val_injective).mono
    (fun _ h ↦ h.1)

end TopologyByExample.IsolatedTwins.Data
