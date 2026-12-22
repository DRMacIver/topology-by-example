/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockPaths
public import TopologyByExample.Theorems.BlockTransfer
public import TopologyByExample.Theorems.TipConnected
public import TopologyByExample.Spaces.CountableTipMeta
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Fréchet–Urysohn extensions with a singleton path component

Use the countable blocks selected from sequences of paths. Every open
neighbourhood of the additional point has countable complement. Thus the
same dimension and connectedness arguments apply as for the cocountable
extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.PathBlockExtension

open BlockTip

variable (X : Type) [TopologicalSpace X] [MetrizableSpace X] [SecondCountableTopology X]

/-- Assign each point its block. -/
def colour : X → Tests X ⊕ X := (exists_blocks X).choose

/-- Add a point whose neighbourhoods omit points in only finitely many blocks. -/
abbrev Extension := Space (colour X)

theorem frechetUrysohn : FrechetUrysohnSpace (Extension X) :=
  frechet (colour X) (exists_blocks X).choose_spec.2.1

theorem separate {a b : Extension X} (h : Joined a b) :
    a ∈ range (old (colour X)) ↔ b ∈ range (old (colour X)) :=
  path_mem (colour X) (exists_blocks X).choose_spec.2.1 (exists_blocks X).choose_spec.2.2 h

theorem aspherical [AsphericalSpace X] : AsphericalSpace (Extension X) :=
  BlockTip.aspherical (colour X) (exists_blocks X).choose_spec.2.1
    (exists_blocks X).choose_spec.2.2

theorem torsion [TorsionFreeFundamentalGroupSpace (Extension X)] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFree (colour X) (exists_blocks X).choose_spec.2.1 (exists_blocks X).choose_spec.2.2

/-- Only countably many points are missed by a neighbourhood of the new point. -/
theorem countable_compl (U : Set (Extension X)) (ho : IsOpen U) (hp : tip (colour X) ∈ U) :
    (old (colour X) ⁻¹' U)ᶜ.Countable := by
  let A := (old (colour X) ⁻¹' U)ᶜ
  have hf : (colour X '' A).Finite := ((BlockTip.isOpen_iff _).mp ho).2 hp
  have hc : (⋃ b ∈ colour X '' A, colour X ⁻¹' {b}).Countable :=
    hf.countable.biUnion fun b _ ↦ (exists_blocks X).choose_spec.1 b
  exact hc.mono fun x hx ↦ mem_iUnion₂.mpr ⟨colour X x, mem_image_of_mem _ hx, rfl⟩

theorem dimension : DimAtMostOneSpace (Extension X) :=
  CountableTip.dimension_of_openEmbedding (old_embedding _) (tip _) (compl_range_old _)
    (countable_compl X)

theorem metacompact : MetacompactSpace (Extension X) := by
  apply metacompactSpace_of_openEmbedding_compact_compl (old_embedding (colour X))
  rw [compl_range_old]
  exact isCompact_singleton

theorem countableDimensional [CountableDimensionalSpace X] :
    CountableDimensionalSpace (Extension X) := by
  let S (b : Bool) : Set (Extension X) :=
    if b then range (old (colour X)) else {tip (colour X)}
  refine PolishSpaces.countableDimensional_of_countable_cover S (eq_univ_of_forall ?_) ?_
  · rintro (_ | x)
    · exact mem_iUnion.mpr ⟨false, mem_singleton _⟩
    · exact mem_iUnion.mpr ⟨true, mem_range_self x⟩
  · rintro (_ | _)
    · change CountableDimensionalSpace ({tip (colour X)} : Set (Extension X))
      exact PolishSpaces.countableDimensional_of_subsingleton
    · exact PolishSpaces.countableDimensionalSpace_of_isEmbedding
        ((old_embedding (colour X)).isEmbedding.toHomeomorph.symm.isEmbedding)

variable [ConnectedSpace X] [Nontrivial X]

theorem connected : PreconnectedSpace (Extension X) :=
  connected_of_countable_remainder (old_embedding _) (tip _) (compl_range_old _)
    (countable_compl X)

theorem locallyConnected [LocallyConnectedSpace X] : LocallyConnectedSpace (Extension X) :=
  locallyConnected_of_countable_remainder (old_embedding _) (tip _) (compl_range_old _)
    (countable_compl X)

end TopologyByExample.PathBlockExtension
