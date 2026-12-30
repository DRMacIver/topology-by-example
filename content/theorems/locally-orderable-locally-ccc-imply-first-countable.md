---
name: 'First countability in locally ccc locally orderable spaces'
kind: implication
hypotheses: [locally-orderable, locally-ccc]
conclusion: first-countable
status: lean
lean: TopologyByExample.LocallyOrderableSpace.first_of_locallyCCC
---
## Statement

Every [locally orderable](../properties/locally-orderable.md)
space satisfying the [local countable chain condition](../properties/locally-ccc.md)
is [first countable](../properties/first-countable.md).

## Proof

At a point $x$, choose a linearly orderable neighbourhood $S$ and
a neighbourhood $U$ satisfying the countable chain condition.
Let $V=\operatorname{int}(S\cap U)$. As an open subspace of $U$,
it satisfies the same chain condition. As a subspace of $S$, it
has convex neighbourhood bases in the restricted order. Hence $V$
is [first countable](go-space-countable-chain-condition-implies-first-countable.md).
It is open and contains $x$, so its countable base at $x$ is also
a base at $x$ in the ambient space. $\blacksquare$
