---
name: Separable scattered countable dense homogeneous spaces are discrete
kind: implication
hypotheses: [separable, scattered, countable-dense-homogeneous]
conclusion: discrete
status: lean
lean: TopologyByExample.discrete_of_separable_scattered_cdh
---
## Statement

Every [separable](../properties/separable.md) [scattered](../properties/scattered.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md) space is
[discrete](../properties/discrete.md).

## Proof

Let $I$ be the set of isolated points. Every nonempty open set has a
relatively isolated point by scatteredness. Since the set is open, that
point is isolated in $X$. Thus $I$ is dense. Also, $I$ is contained in
every dense subset of $X$, so separability makes $I$ countable.

For each $x\in X$ there is therefore a homeomorphism of $X$ carrying
$I$ onto $I\cup\{x\}$. Every homeomorphism preserves $I$, so $x\in I$. $\blacksquare$
