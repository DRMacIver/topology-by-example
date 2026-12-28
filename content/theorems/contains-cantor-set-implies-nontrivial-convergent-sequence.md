---
name: Cantor sets supply nontrivial convergent sequences
kind: implication
hypotheses: [contains-cantor-set]
conclusion: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.ContainsCantorSet.hasSequence
---
## Statement

A space [containing a Cantor set](../properties/contains-cantor-set.md)
has a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

In $\{0,1\}^{\mathbb N}$ let $e_n$ have its only $1$ in coordinate $n$.
These distinct points converge coordinatewise to the zero sequence.
An embedding preserves both their distinctness and their convergence.
$\blacksquare$
