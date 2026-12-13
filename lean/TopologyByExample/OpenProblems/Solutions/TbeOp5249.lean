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

/-!
# TBE-OP-5249: not comp reg, completely normal, connected, not path conn, not compact, cnt compact

We prove the row using `AttachOpenPoint LongLexicographicRay ⊥`. The long lexicographic ray is
completely normal, connected, countably compact, noncompact, and totally path disconnected.
Attaching an open point specialising to `⊥` destroys complete regularity while preserving all the
other properties. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5249

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5249 holds: `AttachOpenPoint LongLexicographicRay ⊥` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x121NotCompletelyRegularAndCompletelyNormalAndConneHD5F89B := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : CountablyCompactSpace LongLexicographicRay :=
    countablyCompactSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  let b₀ : LongLexicographicRay := Classical.arbitrary LongLexicographicRay
  refine ⟨AttachOpenPoint LongLexicographicRay b₀, inferInstance,
    AttachOpenPoint.not_compactSpace LongLexicographicRayProfile.not_compactSpace,
    AttachOpenPoint.completelyNormalSpace,
    AttachOpenPoint.not_completelyRegularSpace,
    AttachOpenPoint.preconnectedSpace,
    AttachOpenPoint.countablyCompactSpace,
    AttachOpenPoint.not_pathPreconnectedSpace hnotPath⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5249
