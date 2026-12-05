---
name: Sequentially discrete sequential spaces are discrete
kind: implication
hypotheses: [sequential, sequentially-discrete]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace
---
## Statement

Every [sequential](../properties/sequential.md),
[sequentially discrete](../properties/sequentially-discrete.md) space is
[discrete](../properties/discrete.md).

## Proof

Let $X$ be sequential and sequentially discrete, and let $S \subseteq X$. If a
sequence $(x_n)$ in $S$ converges to $x \in X$, then $(x_n)$ is eventually equal
to $x$, so $x \in S$. Thus every subset $S$ is sequentially closed, hence closed
because $X$ is sequential. Therefore $X$ is discrete. $\blacksquare$
