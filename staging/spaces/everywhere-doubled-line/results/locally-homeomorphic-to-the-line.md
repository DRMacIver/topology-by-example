---
name: Every point has a neighbourhood homeomorphic to the line
order: 1
status: lean
lean: TopologyByExample.EverywhereDoubledLine.isOpenEmbedding_chart
---
## Statement

For every point $q$ of $X$, the map $\varphi_q$ is a homeomorphism of $\mathbb{R}$ onto an open
subset of $X$.

## Proof

Write $q = (x, i)$. The map $\varphi_q$ is injective, as the first coordinate of $\varphi_q(t)$ is
$t$. It is continuous, since for $U$ open the set $\varphi_q^{-1}(U)$ is open by the definition of
the topology.

It maps open sets to open sets. Let $V \subseteq \mathbb{R}$ be open and $q' = (x', i')$ a point;
we show that $W = \varphi_{q'}^{-1}(\varphi_q(V))$ is open. Since the first coordinate of
$\varphi_q(s)$ is $s$, a point $t \in W$ satisfies $\varphi_{q'}(t) = \varphi_q(t)$, so $t \in V$:
thus $W \subseteq V$. A point $t \in V$ other than $x$ and $x'$ has
$\varphi_{q'}(t) = (t, 0) = \varphi_q(t)$, so $t \in W$. So $W$ is $V$ with at most two points
removed, and it is open, as points of $\mathbb{R}$ are closed.

So $\varphi_q$ is a continuous open injection, a homeomorphism onto its image, which is open.
$\blacksquare$
