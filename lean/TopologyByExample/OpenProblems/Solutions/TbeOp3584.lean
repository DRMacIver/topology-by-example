/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.LocallyMinimal.DirectSum

/-!
# TBE-OP-3584: no non-discrete locally minimal topology on `⨁_{n : ℕ} ℤ/pℤ`

Problem TBE-OP-3584 (Question 7.35(b) of Dikranjan and Megrelishvili, *Minimality conditions in
topological groups*, in *Recent Progress in General Topology III*, Ch. 6, p. 301) asks whether,
for every prime `p`, the countable direct sum `⨁_{n : ℕ} ℤ/pℤ` admits a non-discrete Hausdorff
locally minimal group topology. The answer is no, for every prime `p`:

* D. Peng, *Countably infinite bounded abelian groups admit no non-discrete locally minimal
  group topologies*, arXiv:1912.12764 (2019), preprint, Theorem 1 (read in full), which covers
  every countably infinite abelian group `G` with `nG = 0` for some `n`.

The catalogue statement is "for every prime `p` there is such a topology", so its negation
`disproved` needs only one prime; the stronger answer, for every prime, is
`LocallyMinimal.forall_prime_not_exists_nondiscrete`. The Lean proof is not Peng's: it is the
agents' own elementary argument for countable groups of prime exponent,
`LocallyMinimal.discreteTopology_of_isLocallyMinimalGroup` (see the module docstring of
`TopologyByExample.OpenProblems.Solutions.LocallyMinimal.Bounded`). Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3584

open TopologyByExample.OpenProblems

/-- Not every prime `p` makes `⨁_{n : ℕ} ℤ/pℤ` admit a non-discrete locally minimal group
topology; indeed none does (`LocallyMinimal.forall_prime_not_exists_nondiscrete`). -/
theorem disproved :
    ¬ RecentProgress3Part1.CountablePrimeExponentGroupAdmitsNondiscreteLocallyMinimalTopology :=
  fun h => LocallyMinimal.not_exists_nondiscrete Nat.prime_two
    (h 2 le_rfl fun _ hd => (Nat.dvd_prime Nat.prime_two).1 hd)

end TopologyByExample.OpenProblems.Solutions.TbeOp3584
