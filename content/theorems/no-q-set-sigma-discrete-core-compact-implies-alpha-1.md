---
name: 'Core-compact completely normal $\sigma$-discrete $T_1$ spaces have $\alpha_1$ without uncountable $Q$-sets'
kind: implication
hypotheses: [completely-normal, t1, sigma-discrete, core-compact]
conclusion: alpha-1
axioms: [~uncountable-q-set]
status: lean
lean: TopologyByExample.Alpha.one_of_no_largeQ_coreCompact
lean_proof: "@TopologyByExample.Alpha.one_of_no_largeQ_coreCompact X t h1 h2 h3 h4 a1"
---
## Statement

Assume [there is no uncountable $Q$-set](../axioms/uncountable-q-set.md).
Every [completely normal](../properties/completely-normal.md)
[core-compact](../properties/core-compact.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $C$ be countable and relatively compact, meaning that every open
cover of $X$ has a finite subfamily covering $C$. Each point of
$\overline C$ is [the limit of a sequence from $C$](sigma-discrete-relative-closure.md).
Consequently every discrete subspace of $\overline C$ can be
[coded by a $Q$-set](discrete-limits-q-set.md). The assumption makes
it countable, hence smaller than [the bounding number](bounding-number-bounds.md).

The space is Hausdorff, and core-compactness gives each point a
relatively compact open neighbourhood. This neighbourhood contains
almost all of each set converging to the point. The
[criterion for $\alpha_1$](sigma-discrete-small-layers-alpha-1.md)
applies. $\blacksquare$
