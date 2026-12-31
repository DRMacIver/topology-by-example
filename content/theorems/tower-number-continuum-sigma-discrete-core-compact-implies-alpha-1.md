---
name: 'Core-compact completely normal $\sigma$-discrete $T_1$ spaces have $\alpha_1$ under $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [completely-normal, t1, sigma-discrete, core-compact]
conclusion: alpha-1
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.Alpha.one_of_bounding_coreCompact
lean_proof: "@TopologyByExample.Alpha.one_of_bounding_coreCompact X t h1 h2 h3 h4 (TopologyByExample.Alpha.bounding_of_tower a1)"
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [completely normal](../properties/completely-normal.md)
[core-compact](../properties/core-compact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Since [$\mathfrak t\le\mathfrak b$](tower-number-le-bounding-number.md)
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md), we have
$\mathfrak b=\mathfrak c$.

For countable $C\subseteq X$, the subspace $\overline C$ is separable
and completely normal. By [Jones's inequality](jones-lemma-completely-normal-separable.md),
each discrete subspace $D$ of $\overline C$ satisfies
$|D|<2^{|D|}\le\mathfrak c=\mathfrak b$. The space $X$ is Hausdorff.
Core-compactness gives each point a relatively compact open
neighbourhood, which contains almost all of each set converging to
the point. Apply the [criterion for $\alpha_1$](sigma-discrete-small-layers-alpha-1.md).
$\blacksquare$
