---
name: Pseudoradial spaces without converging injections are P-spaces
kind: implication
hypotheses: [pseudoradial, ~has-nontrivial-convergent-sequence]
conclusion: p-space
status: lean
lean: TopologyByExample.SequenceLimits.pspace_of_no_sequence
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md) space without a
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is a [P-space](../properties/p-space.md).

## Proof

If some countable union $\bigcup_n F_n$ of closed sets were not closed,
pseudoradiality would give a transfinite sequence in the union converging
to a point outside it. For each $n$ choose an index $b_n$ from which
the sequence avoids $F_n$. These indices have no common upper bound,
since the term at such a bound would miss the entire union.

Recursively choose an index at step $n$ at least $b_n$ and beyond the
previous index. Require also that it lie beyond the thresholds for the
finitely many $F_i$ chosen to contain the earlier terms, one set for
each term. The resulting ordinary sequence is injective and converges
to the same limit by cofinality. This is impossible, so countable unions
of closed sets are closed. Taking complements gives the result. $\blacksquare$
