---
name: 'Without uncountable $Q$-sets, completely normal $\sigma$-discrete $R_0$ spaces of pointwise countable type have $\alpha_1$'
kind: implication
hypotheses: [r0, sigma-discrete, completely-normal, pointwise-countable-type]
conclusion: alpha-1
axioms: [~uncountable-q-set]
status: lean
lean: TopologyByExample.Alpha.one_of_no_largeQ_type
lean_proof: "@TopologyByExample.Alpha.one_of_no_largeQ_type X t h1 h2 h3 h4 a1"
---
## Statement

Assume [there is no uncountable $Q$-set](../axioms/uncountable-q-set.md).
Every [completely normal](../properties/completely-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Pass to the $T_1$ quotient as in the
[proof for $\alpha_3$](completely-normal-r0-sigma-discrete-pointwise-countable-type-alpha-3.md).
It suffices to prove [$\alpha_1$ there](kolmogorov-quotient-alpha-1.md),
and the [compact subspace test](pointwise-countable-type-compact-alpha-test.md)
reduces this to compact subspaces $K$ of the quotient.

Each $K$ is Hausdorff, completely normal and $\sigma$-discrete.
Every countable $C\subseteq K$ is relatively compact in $K$, so
[sequences from $C$ reach all its closure points](sigma-discrete-relative-closure.md).
Every discrete subspace of this closure can therefore be
[coded by a $Q$-set](discrete-limits-q-set.md). It is countable by
assumption and so smaller than [the bounding number](bounding-number-bounds.md).
Apply the [small layer criterion](sigma-discrete-small-layers-alpha-1.md)
with $K$ itself as the relatively compact set at every point.
$\blacksquare$
