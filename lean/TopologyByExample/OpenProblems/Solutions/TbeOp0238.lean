/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.FreeTransport

/-!
# A countably compact free abelian group in ZFC

Problem TBE-OP-0238 (Tomita; Pearl's problem list, Contributed Problems S22) asks whether in ZFC
some nontrivial free abelian group admits a Hausdorff countably compact group topology. Fraga and
Rodrigues (arXiv:2608.17317, preprint) construct such a topology on the free abelian group of
rank `𝔠`; we use it on `ContinuumIndex →₀ ℤ`, written multiplicatively.

The construction is in the modules `TopologyByExample.OpenProblems.Solutions.Wallace.*`, adapted
from the authors' Lean companion (Apache-2.0).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0238

open TopologyByExample.Wallace

/-- Some nontrivial free abelian group admits a Hausdorff countably compact group topology
(Fraga–Rodrigues). -/
theorem proved :
    OpenProblems.PearlTopologyProceedings1.PearlS22FreeAbelianGroupCountablyCompactZfc := by
  obtain ⟨t, htg, ht2, hcc⟩ := continuumFreeGroup_topology
  exact pearlS22_of_topology t htg ht2 hcc

end TopologyByExample.OpenProblems.Solutions.TbeOp0238
