---
name: First countable nodec spaces are countable-dimensional
kind: implication
hypotheses: [nodec, first-countable]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.NodecSpace.countableDimensional
---
## Statement

Every [first countable](../properties/first-countable.md)
[nodec](../properties/nodec.md) space is
[countable-dimensional](../properties/countable-dimensional.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is [first countable](kolmogorov-quotient-first-countable.md),
[nodec](kolmogorov-quotient-nodec.md) and $T_0$. Thus it is
[σ-discrete](nodec-first-countable-t0-imply-sigma-discrete.md),
hence [countable-dimensional](sigma-discrete-implies-countable-dimensional.md).
Countable dimension [passes back to the space](kolmogorov-quotient-countable-dimensional.md).
$\blacksquare$
