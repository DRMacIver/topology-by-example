/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.LocallyMinimal.DirectSum

/-!
# TBE-OP-2432: no non-discrete locally minimal topology on the countable Boolean group

Problem TBE-OP-2432 (Question 7.35(a) of Dikranjan and Megrelishvili, *Minimality conditions in
topological groups*, in *Recent Progress in General Topology III*, Ch. 6, p. 301, recording a
question of Außenhofer, Chasco, Dikranjan and Domínguez) asks whether the countably infinite
Boolean group `⨁_{n : ℕ} ℤ/2ℤ` admits a non-discrete Hausdorff locally minimal group topology.
The answer is no:

* D. Peng, *Countably infinite bounded abelian groups admit no non-discrete locally minimal
  group topologies*, arXiv:1912.12764 (2019), preprint, Theorem 1 (read in full).

The Lean proof is not Peng's: it is the agents' own elementary argument for countable groups of
prime exponent, `LocallyMinimal.discreteTopology_of_isLocallyMinimalGroup` (see the module
docstring of `TopologyByExample.OpenProblems.Solutions.LocallyMinimal.Bounded`).
Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2432

open TopologyByExample.OpenProblems

/-- The countably infinite Boolean group admits no non-discrete locally minimal group
topology. -/
theorem disproved :
    ¬ RecentProgress3Part1.CountableBooleanGroupAdmitsNondiscreteLocallyMinimalTopology :=
  LocallyMinimal.not_exists_nondiscrete Nat.prime_two

end TopologyByExample.OpenProblems.Solutions.TbeOp2432
