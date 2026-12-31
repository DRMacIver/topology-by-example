---
name: 'Completely normal $\sigma$-discrete $R_0$ spaces of pointwise countable type have $\alpha_1$ under $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [r0, sigma-discrete, completely-normal, pointwise-countable-type]
conclusion: alpha-1
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.Alpha.one_of_bounding_type
lean_proof: "@TopologyByExample.Alpha.one_of_bounding_type X t h1 h2 h3 h4 (TopologyByExample.Alpha.bounding_of_tower a1)"
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [completely normal](../properties/completely-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

By [$\mathfrak t\le\mathfrak b$](tower-number-le-bounding-number.md)
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md),
we have $\mathfrak b=\mathfrak c$.

Pass to the $T_1$ quotient as in the
[proof for $\alpha_3$](completely-normal-r0-sigma-discrete-pointwise-countable-type-alpha-3.md).
It suffices to prove [$\alpha_1$ there](kolmogorov-quotient-alpha-1.md).
By the [compact subspace test](pointwise-countable-type-compact-alpha-test.md)
we need only treat a compact subspace $K$ of the quotient.

The space $K$ is Hausdorff, completely normal and $\sigma$-discrete.
For countable $C\subseteq K$ the closure in $K$ is separable and
completely normal. [Jones's inequality](jones-lemma-completely-normal-separable.md)
bounds the size of every discrete subspace $D$ of this closure by
$|D|<2^{|D|}\le\mathfrak c=\mathfrak b$. Use the
[small layer criterion](sigma-discrete-small-layers-alpha-1.md)
with $K$ itself as the relatively compact set at every point.
$\blacksquare$
