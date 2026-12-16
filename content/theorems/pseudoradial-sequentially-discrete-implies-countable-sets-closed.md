---
name: 'Countable subsets of pseudoradial sequentially discrete spaces are closed'
kind: implication
hypotheses: [pseudoradial, sequentially-discrete]
conclusion: countable-sets-closed
status: lean
lean: TopologyByExample.countableSetsClosed_of_pseudo
---
## Statement

Countable subsets of pseudoradial sequentially discrete spaces are closed.

## Proof

Let $A$ be countable. Consider a transfinite sequence in $A$ converging to $x$.
If a value occurs
cofinally often, its constant sequence converges to $x$ and hence equals
$x$ by [sequential discreteness](../properties/sequentially-discrete.md).

Otherwise choose for each value an index after all of its occurrences.
These countably many indices are cofinal, since a common strict upper
bound would leave no possible value at that index. Taking successive
maxima in an enumeration with repetitions gives a nondecreasing cofinal
ordinary sequence of indices. The corresponding sequence of values
still converges to $x$, so it is eventually equal to $x$. Thus $x\in A$
in either case and [pseudoradiality](../properties/pseudoradial.md)
makes $A$ closed. $\blacksquare$
