/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BasicHomogeneity
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Two formulations of basic homogeneity for real topological vector spaces

TBE-OP-2193 asks for a basis transitive under self-homeomorphisms, whereas
TBE-OP-2843 compares nonempty basis elements. Removing the empty set from
a basis proves that these assertions are equivalent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems

open Banach Opit2Ch57To70 PearlTopologyProceedings2

/-- The two conventions for basic homogeneity agree for every space. -/
theorem isBHomogeneous_iff {X : Type*} [TopologicalSpace X] :
    IsBHomogeneous X ↔ BasicallyHomogeneous X :=
  BasicallyHomogeneous.iff_nonempty.symm

/-- TBE-OP-2193 and TBE-OP-2843 are equivalent. -/
theorem georgeMasonTopologicalVectorSpaceBasicallyHomogeneous_iff :
    GeorgeMasonTopologicalVectorSpaceBasicallyHomogeneous ↔
      OxfordMatveev2TopologicalVectorSpaceBHomogeneous := by
  constructor
  · intro h E _ _ _ hT hA hN hS
    exact isBHomogeneous_iff.mpr (h E ⟨hT, hA, hN, hS⟩)
  intro h E _ _ _ hE
  exact isBHomogeneous_iff.mp (h E hE.1 hE.2.1 hE.2.2.1 hE.2.2.2)

end TopologyByExample.OpenProblems
