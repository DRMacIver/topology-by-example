---
name: "Small $Q$-sets give $\\alpha_1$ in completely normal core-compact $\\sigma$-discrete Hausdorff spaces"
kind: general
concerns:
  properties: [completely-normal, t2, sigma-discrete, core-compact, alpha-1]
status: lean
lean: TopologyByExample.Alpha.one_of_small_qSets_coreCompact
---
## Statement

Suppose every [$Q$-set](../axioms/uncountable-q-set.md) in Cantor
space has cardinality less than the
[bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak b$.
Then every [completely normal](../properties/completely-normal.md)
[core-compact](../properties/core-compact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md) Hausdorff space
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $X$ be such a space. Call a set *relatively compact* if every
open cover of $X$ has a finite subfamily covering it. Take any
countable relatively compact $C\subseteq X$. Since $X$ is
[$T_1$](t2-implies-t1.md), each point of $\overline C$ is
[the limit of a sequence from $C$](sigma-discrete-relative-closure.md).
Every discrete subspace of $\overline C$ therefore
[admits an injection into Cantor space with a $Q$-set as image](discrete-limits-q-set.md).
Its size is less than $\mathfrak b$ by hypothesis.

At each $x\in X$, apply core-compactness to the open set $X$.
It gives a relatively compact open neighbourhood $V$ of $x$.
Every set converging to $x$ has only finitely many points outside
$V$. Together with the discrete subspace bound this verifies the
[criterion for $\alpha_1$](sigma-discrete-small-layers-alpha-1.md).
$\blacksquare$
