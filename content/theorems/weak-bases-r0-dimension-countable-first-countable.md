---
name: 'First countability from weak bases with finite dimension and a countable homeomorphism group'
kind: implication
hypotheses: [r0, weakly-first-countable, finite-dimensional, frechet-urysohn, countable-homeomorphism-group]
conclusion: first-countable
status: lean
lean: TopologyByExample.WeakLimits.first_dimension_countable
lean_proof: "@TopologyByExample.WeakLimits.first_dimension_countable X t h1 h2 h3 h4 h5"
---
## Statement

Suppose $X$ is a [weakly first countable](../properties/weakly-first-countable.md)
[finite-dimensional](../properties/finite-dimensional.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[$R_0$](../properties/r0.md) space with
[a countable homeomorphism group](../properties/countable-homeomorphism-group.md).
Then $X$ is a [first countable](../properties/first-countable.md) space.

## Proof

The Kolmogorov quotient $Y$ of $X$ is
[$T_1$](kolmogorov-quotient-r0.md) and
[weakly first countable](kolmogorov-quotient-weak-first-countable-homeomorphisms.md).
$Y$ has [finite dimension](kolmogorov-quotient-finite-dimensional.md).
The [Fréchet–Urysohn property](kolmogorov-quotient-frechet-urysohn.md) also passes to $Y$.

The [weak base theorem](weakly-first-countable-t1-finite-dimensional-frechet-urysohn-implies-first-countable.md) gives
first countability on $Y$. The property
[lifts to $X$](kolmogorov-quotient-first-countable.md). $\blacksquare$
