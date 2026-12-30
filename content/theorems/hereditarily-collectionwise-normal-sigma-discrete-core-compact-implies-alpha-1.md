---
name: 'Hereditarily collectionwise normal core-compact $\sigma$-discrete $T_1$ spaces have $\alpha_1$'
kind: implication
hypotheses: [hereditarily-collectionwise-normal, t1, sigma-discrete, core-compact]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_collectionwise_coreCompact
---
## Statement

Every [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md)
[core-compact](../properties/core-compact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The space is [completely normal](hereditarily-collectionwise-normal-implies-completely-normal.md)
and $T_1$, hence Hausdorff. For any countable $C\subseteq X$ the
subspace $\overline C$ is separable, so it satisfies the countable
chain condition. It is still hereditarily collectionwise normal and
therefore has [countable spread](ccc-hereditarily-collectionwise-normal-implies-countable-spread.md).
Each discrete subspace of $\overline C$ is thus smaller than
$\mathfrak b$, since a countable family of functions has a common
eventual bound by diagonalisation.

At each point core-compactness gives an open neighbourhood covered
by finitely many members of any open cover of $X$. It contains almost
all of every set converging to the point. The
[criterion for $\alpha_1$](sigma-discrete-small-layers-alpha-1.md)
applies. $\blacksquare$
