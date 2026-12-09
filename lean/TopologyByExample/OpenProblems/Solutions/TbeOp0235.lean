/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.FreeTransport

/-!
# A countably compact group topology on the free abelian group of rank `𝔠`, in ZFC

Problem TBE-OP-0235 (Tkachenko; Comfort's chapter of *Open Problems in Topology*, Question 3C.1)
asks whether the free abelian group on continuum many generators admits a Hausdorff countably
compact group topology in ZFC. Fraga and Rodrigues (arXiv:2608.17317, preprint) answer it
positively: every torsion-free abelian group of cardinality `𝔠` admits such a topology, which
moreover has no nontrivial convergent sequences. The catalogue statement quantifies over every
group `G` free on a family `ι : ℝ → G`; such a group is isomorphic to the free abelian group on
the initial ordinal of `𝔠`, and the topology is pulled back along the isomorphism.

The construction is in the modules `TopologyByExample.OpenProblems.Solutions.Wallace.*`, adapted
from the authors' Lean companion (Apache-2.0).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0235

open TopologyByExample.Wallace

/-- The free abelian group on `𝔠` generators admits a Hausdorff countably compact group
topology (Fraga–Rodrigues). -/
theorem proved :
    OpenProblems.Opit1GeneralContinuaAlgCp.TkachenkoFreeAbelianContinuumCountablyCompactZfc := by
  obtain ⟨t, htg, ht2, hcc⟩ := continuumFreeGroup_topology
  exact tkachenko_of_topology mk_continuumIndex_eq_mk_real t htg ht2 hcc

end TopologyByExample.OpenProblems.Solutions.TbeOp0235
