---
name: 'Completely normal core-compact $\sigma$-discrete $T_1$ spaces have $\alpha_3$'
kind: implication
hypotheses: [completely-normal, t1, sigma-discrete, core-compact]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_of_coreCompact_discrete
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[core-compact](../properties/core-compact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space has [$\alpha_3$](../properties/alpha-3.md).

## Proof

For $x\in X$ apply core-compactness to $X$ itself to obtain an open
neighbourhood $V$ of $x$ such that every open cover of $X$ has a
finite subfamily covering $V$. As a neighbourhood, $V$ contains all
but finitely many points of every set converging to $x$. This gives
the [two conditions for $\alpha_3$](sigma-discrete-relative-alpha-3.md).
$\blacksquare$
