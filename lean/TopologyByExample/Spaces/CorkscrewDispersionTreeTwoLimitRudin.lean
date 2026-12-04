/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinStatements
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.CorkscrewDispersionTreeSeparation

/-!
# Tychonoff corkscrew dispersion tree over the two-limit sequence and Rudin's Dowker space

Applying `TopologyByExample.CorkscrewDispersionTree` to the disjoint sum
`TwoLimitSequence ⊕ RudinDowker.Space` yields a ZFC example of a nontrivial, T₁, non-Hausdorff,
strongly connected space with a dispersion point that is not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample

/-- The Tychonoff corkscrew dispersion tree over `TwoLimitSequence ⊕ RudinDowker.Space`. -/
abbrev S1ClusterCT1NonT2NonCM : Type :=
  CorkscrewDispersionTree (TwoLimitSequence ⊕ RudinDowker.Space)

namespace S1ClusterCT1NonT2NonCM

/-- `S1ClusterCT1NonT2NonCM` is nonempty. -/
theorem nonempty : Nonempty S1ClusterCT1NonT2NonCM := inferInstance

/-- `S1ClusterCT1NonT2NonCM` is nontrivial. -/
theorem nontrivial : Nontrivial S1ClusterCT1NonT2NonCM := by
  have : Nonempty (TwoLimitSequence ⊕ RudinDowker.Space) := ⟨.inl (.lim false)⟩
  exact inferInstance

/-- `S1ClusterCT1NonT2NonCM` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton S1ClusterCT1NonT2NonCM :=
  not_subsingleton_iff_nontrivial.mpr nontrivial

/-- `S1ClusterCT1NonT2NonCM` is T₁. -/
theorem t1Space : T1Space S1ClusterCT1NonT2NonCM :=
  CorkscrewDispersionTree.t1Space

/-- `S1ClusterCT1NonT2NonCM` is not Hausdorff, since `TwoLimitSequence` embeds into stage `0`. -/
theorem not_t2Space : ¬T2Space S1ClusterCT1NonT2NonCM := by
  refine S1ClusterCTree.not_t2Space_of_not fun _ ↦ ?_
  exact TwoLimitSequence.not_t2Space
    (T2Space.of_injective_continuous
      (f := (Sum.inl : TwoLimitSequence → TwoLimitSequence ⊕ RudinDowker.Space))
      Sum.inl_injective continuous_inl)

/-- `S1ClusterCT1NonT2NonCM` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace S1ClusterCT1NonT2NonCM :=
  CorkscrewDispersionTree.stronglyConnectedSpace

/-- `S1ClusterCT1NonT2NonCM` has `.apex` as a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint S1ClusterCT1NonT2NonCM := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  have : TotallyDisconnectedSpace (TwoLimitSequence ⊕ RudinDowker.Space) :=
    S1ClusterCTree.totallyDisconnectedSpace_sum
  exact S1ClusterCTree.hasDispersionPoint_of_totallyDisconnected

/-- `S1ClusterCT1NonT2NonCM` is not countably metacompact, since Rudin's Dowker space embeds as a
closed subspace. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace S1ClusterCT1NonT2NonCM := by
  refine CorkscrewDispersionTree.not_countablyMetacompactSpace_of_not fun _ ↦ ?_
  have : CountablyMetacompactSpace RudinDowker.Space :=
    (IsClosedEmbedding.inr (X := TwoLimitSequence)
      (Y := RudinDowker.Space)).countablyMetacompactSpace
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

end S1ClusterCT1NonT2NonCM

end TopologyByExample
