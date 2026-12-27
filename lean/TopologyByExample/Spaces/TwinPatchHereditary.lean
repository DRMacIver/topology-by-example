/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchRegular
public import TopologyByExample.Spaces.TwinPatchReserved
public import TopologyByExample.Theorems.RealcompactFibres

/-!
# Hereditary realcompactness and local metrizability

Restriction of the code map to a compact sheet gives an embedding.
On any carrier its fibres have at most two points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Topology TopologicalSpace Filter

theorem System.sheet_embedding (M : System) (a : Point) :
    IsClosedEmbedding (fun x : M.sheet a ↦ M.code x.val) := by
  have : CompactSpace (M.sheet a) := isCompact_iff_compactSpace.mp (M.sheet_compact a)
  exact (M.continuous_code.comp continuous_subtypeVal).isClosedEmbedding fun x y h ↦
    Subtype.ext (M.sheet_inj a x.property y.property h)

theorem System.locally_metrizable (M : System) : LocallyMetrizableSpace M.Space := by
  constructor
  intro x
  obtain ⟨a, rfl⟩ := M.point.surjective x
  exact ⟨M.sheet a, (M.open_sheet a).mem_nhds (M.sheet_mem a),
    (M.sheet_embedding a).isEmbedding.metrizableSpace⟩

namespace Carrier

variable (D : Carrier)

theorem locally_metrizable : LocallyMetrizableSpace D.Space := by
  have := D.system.locally_metrizable
  exact LocallyMetrizableSpace.of_embedding D.embedding.isEmbedding

theorem hereditary_realcompact : HereditarilyRealcompactSpace D.Space := by
  have := D.clopen_basis
  exact hereditaryRealcompact_of_countable_fibres
    (D.system.continuous_code.comp continuous_subtypeVal)
    (fun y ↦ (D.system.small_preimage (countable_singleton y)).preimage Subtype.val_injective)

/-- The carrier is the closure of countably many points of the ambient space. -/
def Sampled : Prop := ∃ A : Set D.system.Space, A.Countable ∧ closure A = D.region

theorem separable (h : D.Sampled) : SeparableSpace D.Space := by
  obtain ⟨A, ha, he⟩ := h
  have : Countable A := ha.to_subtype
  have hi := subset_closure.trans he.subset
  have hd : DenseRange (inclusion hi) := (denseRange_inclusion_iff hi).mpr he.symm.subset
  exact hd.separableSpace (continuous_inclusion _)

end Carrier

theorem Forest.Marked.sampled {T : Forest} (h : T.Marked) : h.carrier.Sampled :=
  ⟨_, countable_range (T.system.point ∘ seed), rfl⟩

end TopologyByExample.TwinPatches
