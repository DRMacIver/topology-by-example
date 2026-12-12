/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5231: not regular, completely normal, connected, not path conn, not Lindelöf, WLC

We prove the row using `AttachOpenPoint LongLexicographicRay ⊥`. The long lexicographic ray is a
completely normal, connected, weakly locally compact, non-Lindelöf, totally path disconnected
space. Attaching an open point specialising to `⊥` destroys regularity while preserving all the
other properties. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5231

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5231 holds: `AttachOpenPoint LongLexicographicRay ⊥` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x103NotRegularAndCompletelyNormalAndConnectedAndNotH21B16B := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongLexicographicRay := regularSpace_of_t1Space_of_normalSpace
  have : CountablyCompactSpace LongLexicographicRay :=
    countablyCompactSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded
  have : WeaklyLocallyCompactSpace LongLexicographicRay :=
    LongLexicographicRayProfile.weaklyLocallyCompactSpace
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  have hnotLind : ¬LindelofSpace LongLexicographicRay := fun _ ↦ by
    have : ParacompactSpace LongLexicographicRay :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact LongLexicographicRayProfile.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  let b₀ : LongLexicographicRay := Classical.arbitrary LongLexicographicRay
  refine ⟨AttachOpenPoint LongLexicographicRay b₀, inferInstance,
    AttachOpenPoint.completelyNormalSpace,
    AttachOpenPoint.preconnectedSpace,
    AttachOpenPoint.not_lindelofSpace hnotLind,
    AttachOpenPoint.not_pathPreconnectedSpace hnotPath,
    AttachOpenPoint.not_regularSpace,
    AttachOpenPoint.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5231
