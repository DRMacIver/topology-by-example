---
name: '$\alpha_1$ from weak bases with finite dimension and a countable homeomorphism group'
kind: implication
hypotheses: [r0, weakly-first-countable, finite-dimensional, countable-homeomorphism-group]
conclusion: alpha-1
status: lean
lean: TopologyByExample.WeakLimits.alpha_dimension_countable
lean_proof: "@TopologyByExample.WeakLimits.alpha_dimension_countable X t h1 h2 h3 h4"
---
## Statement

Suppose $X$ is a [weakly first countable](../properties/weakly-first-countable.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space with
[a countable homeomorphism group](../properties/countable-homeomorphism-group.md).
Then $X$ is an [$\alpha_1$](../properties/alpha-1.md) space.

## Proof

The Kolmogorov quotient $Y$ of $X$ is
[$T_1$](kolmogorov-quotient-r0.md) and
[weakly first countable](kolmogorov-quotient-weak-first-countable-homeomorphisms.md).
$Y$ has [finite dimension](kolmogorov-quotient-finite-dimensional.md).

The [weak base theorem](weakly-first-countable-t1-finite-dimensional-implies-alpha-1.md) gives
$\alpha_1$ on $Y$. The property
[lifts to $X$](kolmogorov-quotient-alpha-1.md). $\blacksquare$
