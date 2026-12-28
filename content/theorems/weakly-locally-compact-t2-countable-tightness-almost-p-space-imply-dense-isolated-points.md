---
name: Isolated points in locally compact almost P-spaces of countable tightness
kind: implication
hypotheses: [weakly-locally-compact, t2, countable-tightness, almost-p-space]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.AlmostPSpace.denseIsolated_of_tight
---
## Statement

A [weakly locally compact](../properties/weakly-locally-compact.md)
[Hausdorff](../properties/t2.md) [almost P-space](../properties/almost-p-space.md)
with [countable tightness](../properties/countable-tightness.md) has
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

Let $U$ be a nonempty open set. Take a compact neighbourhood inside $U$
and choose a nonempty zero set $K$ inside its interior, using complete
regularity. Then $K$ is compact and $G_\delta$.

The set $K$ is a nonempty compact Hausdorff space and inherits
countable tightness. By the theorem on
[closed $G_\delta$ sets inside countable closures](closed-gdelta-countable-hull.md)
there are a nonempty $G_\delta$ subset $G$ of $K$ and a countable set
$D\subseteq K$ with $G\subseteq\overline D$.

Since $K$ is $G_\delta$,
so is $G$ in the original space. Now $G\setminus D$ is $G_\delta$ and
has empty interior, hence is empty. Thus $G$ is countable. Each of its
points is itself $G_\delta$, by deleting the other countably many points,
and therefore isolated by the almost P property. $\blacksquare$
