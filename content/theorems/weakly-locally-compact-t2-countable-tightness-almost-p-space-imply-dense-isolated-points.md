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

We use the fact that a nonempty compact Hausdorff space of countable
tightness contains a nonempty closed $G_\delta$ set lying in the closure
of a countable set. To see this, suppose otherwise. Recursively choose
points $x_\alpha$ and nested closed $G_\delta$ sets $H_\alpha$ containing
them, for $\alpha<\omega_1$. The intersection of all earlier sets is
nonempty by compactness and is still $G_\delta$. Choose $x_\alpha$ there
outside the closure of the earlier points. Intersect with a zero set
containing $x_\alpha$ and missing that closure to obtain $H_\alpha$.
By compactness some point belongs to the closure of every tail of the
sequence, hence to all $H_\alpha$. Countable tightness puts it in the
closure of a countable initial segment, a contradiction.

Apply this fact to $K$ to get a nonempty $G_\delta$ set $G\subseteq K$
contained in the closure of a countable set $D$. Since $K$ is $G_\delta$,
so is $G$ in the original space. Now $G\setminus D$ is $G_\delta$ and
has empty interior, hence is empty. Thus $G$ is countable. Each of its
points is itself $G_\delta$, by deleting the other countably many points,
and therefore isolated by the almost P property. $\blacksquare$
