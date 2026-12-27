/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Consequences
public import TopologyByExample.Theorems.DiamondCovers.Submeta
public import TopologyByExample.Theorems.Paracompactness

/-!
# Paracompactness from the clopen partition

Each clopen part inherits countable paracompactness and is Lindelöf.
This gives a locally finite refinement on each part, hence on the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DiamondCovers

open Set Cardinal Topology Order SpecialAronszajn OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X]

variable [CountablyParacompactSpace X]

/-- A countably paracompact sum of σ-compact spaces is paracompact. -/
theorem paracompact_of_partition {ι : Type*} {f : X → ι} (hl : IsLocallyConstant f)
    (hf : ∀ i, IsSigmaCompact {x | f x = i}) : ParacompactSpace X := by
  refine CompactHausdorff.paracompactSpace_of_clopen_paracompact_partition
    (fun i ↦ hl.isClopen_fiber i) ?_ ?_ ?_
  · exact fun i j h ↦ disjoint_left.mpr fun _ hi hj ↦
      h ((show f _ = i from hi).symm.trans hj)
  · exact eq_univ_iff_forall.mpr fun x ↦ mem_iUnion.mpr ⟨f x, rfl⟩
  · intro i
    have : SigmaCompactSpace {x | f x = i} := isSigmaCompact_iff_sigmaCompactSpace.mp (hf i)
    have : CountablyParacompactSpace {x | f x = i} :=
      (IsClosedEmbedding.subtypeVal (hl.isClopen_fiber i).isClosed).countablyParacompactSpace
    exact paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

variable [LocallyRelativelyCompactSpace X]

/-- Under diamond on stationary subsets of ω₁, the meta-Lindelöf assumption gives
paracompactness with no restriction on the number of clopens. -/
theorem paracompact_meta [MetaLindelofSpace X] (h : AllGuesses)
    (hs : Cardinals.density X ≤ 𝔠) : ParacompactSpace X := by
  obtain ⟨f, hl, hf⟩ := partition_of_density h hs
  exact paracompact_of_partition hl hf

/-- The same conclusion under submetacompactness and diamond for stationary systems. -/
theorem paracompact_submeta [SubmetacompactSpace X] (h : DiamondForStationarySystems)
    (hs : Cardinals.density X ≤ 𝔠) : ParacompactSpace X := by
  obtain ⟨f, hl, hf⟩ := partition_submeta h hs
  exact paracompact_of_partition hl hf

end TopologyByExample.DiamondCovers
