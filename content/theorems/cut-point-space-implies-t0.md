---
name: Cut-point spaces are T₀
kind: implication
hypotheses: [cut-point-space]
conclusion: t0
status: lean
lean: TopologyByExample.ForbiddenTriples.t0Space_of_cutPointSpace
---
## Statement

Every [cut-point space](../properties/cut-point-space.md) is [T₀](../properties/t0.md).

## Proof

Suppose $x$ and $y$ are distinct points of $X$ that belong to exactly the
same open sets. Choose open sets $U,V$ in $X$ whose traces give a separation
of $X \setminus \{x\}$. Exactly one of $U,V$ contains $y$, so exactly one
contains $x$. Thus $U,V$ themselves separate $X$, contrary to connectedness.
$\blacksquare$
