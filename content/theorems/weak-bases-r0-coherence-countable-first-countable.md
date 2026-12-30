---
name: 'First countability from weak bases with coherence and well-filteredness and a countable homeomorphism group'
kind: implication
hypotheses: [r0, weakly-first-countable, coherent, well-filtered, frechet-urysohn, countable-homeomorphism-group]
conclusion: first-countable
status: lean
lean: TopologyByExample.WeakLimits.first_coherence_countable
lean_proof: "@TopologyByExample.WeakLimits.first_coherence_countable X t h1 h2 h3 h4 h5 h6"
---
## Statement

Suppose $X$ is a [weakly first countable](../properties/weakly-first-countable.md)
[coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
[$R_0$](../properties/r0.md) space with
[a countable homeomorphism group](../properties/countable-homeomorphism-group.md).
Then $X$ is a [first countable](../properties/first-countable.md) space.

## Proof

The Kolmogorov quotient $Y$ of $X$ is
[$T_1$](kolmogorov-quotient-r0.md) and
[weakly first countable](kolmogorov-quotient-weak-first-countable-homeomorphisms.md).
It is also [coherent](kolmogorov-quotient-coherent.md) and
[well-filtered](kolmogorov-quotient-well-filtered.md), hence
[$k_2$-Hausdorff](t1-coherent-well-filtered-implies-k2-hausdorff.md).
Thus it has [unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).
The [Fréchet–Urysohn property](kolmogorov-quotient-frechet-urysohn.md) also passes to $Y$.

The [weak base theorem](t1-weakly-first-countable-frechet-urysohn-unique-sequential-limits-implies-first-countable.md) gives
first countability on $Y$. The property
[lifts to $X$](kolmogorov-quotient-first-countable.md). $\blacksquare$
