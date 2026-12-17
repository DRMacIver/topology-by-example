---
value: true
status: lean
lean: TopologyByExample.ContinuumCube.injectivelyPathConnectedSpace
---
For distinct $f, g \in I^I$, define $\gamma : I \to I^I$ by
$\gamma(t)(x) = (1 - t)f(x) + t g(x)$ for $t, x \in I$. Since $I$ is convex, $\gamma(t) \in I^I$
for every $t \in I$, and $\gamma$ is continuous because each coordinate map
$t \mapsto (1 - t)f(x) + t g(x)$ is continuous. Since $f \ne g$, there is a coordinate $x_0 \in I$
with $f(x_0) \ne g(x_0)$, and the coordinate $t \mapsto (1 - t)f(x_0) + t g(x_0)$ is injective; hence
$\gamma$ is injective. Because $I$ is compact and $I^I$ is [Hausdorff](t2.md), $\gamma$ is a
topological embedding, so it is an arc from $f$ to $g$. $\blacksquare$
