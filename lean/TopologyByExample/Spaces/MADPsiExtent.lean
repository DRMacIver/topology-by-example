/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MADPsiSpace

/-!
# A closed discrete set of size continuum in the MAD Ψ-space

The added points include all the binary branches used to construct
the almost-disjoint family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.MADPsiSpace

theorem closedDiscreteContinuum :
    ∃ D : Set MADPsiSpace, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D :=
  ⟨PsiSpace.addedPoints, PsiSpace.isClosed_addedPoints,
    isDiscrete_iff_discreteTopology.mpr inferInstance, continuum_le_mk_addedPoints⟩

end TopologyByExample.MADPsiSpace
