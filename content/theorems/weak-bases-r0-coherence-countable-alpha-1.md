---
name: '$\alpha_1$ from weak bases with coherence and well-filteredness and a countable homeomorphism group'
kind: implication
hypotheses: [r0, weakly-first-countable, coherent, well-filtered, countable-homeomorphism-group]
conclusion: alpha-1
status: lean
lean: TopologyByExample.WeakLimits.alpha_coherence_countable
lean_proof: "@TopologyByExample.WeakLimits.alpha_coherence_countable X t h1 h2 h3 h4 h5"
---
## Statement

Suppose $X$ is a [weakly first countable](../properties/weakly-first-countable.md)
[coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) space with
[a countable homeomorphism group](../properties/countable-homeomorphism-group.md).
Then $X$ is an [$\alpha_1$](../properties/alpha-1.md) space.

## Proof

The Kolmogorov quotient $Y$ of $X$ is
[$T_1$](kolmogorov-quotient-r0.md) and
[weakly first countable](kolmogorov-quotient-weak-first-countable-homeomorphisms.md).
It is also [coherent](kolmogorov-quotient-coherent.md) and
[well-filtered](kolmogorov-quotient-well-filtered.md), hence
[$k_2$-Hausdorff](t1-coherent-well-filtered-implies-k2-hausdorff.md).
Thus it has [unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).

The [weak base theorem](weakly-first-countable-unique-sequential-limits-implies-alpha-1.md) gives
$\alpha_1$ on $Y$. The property
[lifts to $X$](kolmogorov-quotient-alpha-1.md). $\blacksquare$
