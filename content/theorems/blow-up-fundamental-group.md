---
name: Blow-down preserves the fundamental group
kind: general
concerns: {properties: [topological-manifold, simply-connected, abelian-fundamental-group, finite-fundamental-group, torsion-free-fundamental-group]}
status: lean
lean: TopologyByExample.BlowUp.down_fundamentalGroup
---
## Statement

Let $M$ be a compact connected Hausdorff space locally homeomorphic
to $\mathbb R^{2n}$, where $n\ge 2$. Let $B$ be the
[blow-up](blow-up-side.md) of a point in $M$ in complex dimension
$n$ and suppose $B$ is path connected. The blow-down
$d:B\to M$ induces an isomorphism on fundamental groups at
every base point.

## Proof

Write $c=b(0)$ and let $V=M\setminus\{c\}$. The punctured ball
$U\cap V$ is path connected. Every path component of $V$ meets
it, since a path in $M$ from a point of $V$ to $c$ enters the
ball before it first reaches $c$. Hence $V$ is path connected.
It is locally Euclidean, so admits a cover by simply connected
open sets.

The intersection has the homotopy type of $S^{2n-1}$, which
is simply connected. The ball $U$ is simply connected, and
$d^{-1}(U)$ retracts to
[simply connected projective space](../families/complex-projective-spaces/values/simple.md)
by [the side projection](blow-up-side.md). Since $d$ is a
[homeomorphism over $V$](blow-up-down.md), the intersections
agree. Applying [the open attachment theorem](simply-connected-open-attachment.md)
to both covers gives isomorphisms induced by
$V\hookrightarrow M$ and $d^{-1}(V)\hookrightarrow B$.
Blow-down commutes with these inclusions, so it induces an
isomorphism at any base point over $V$. Change of base point
along paths gives the assertion everywhere. $\blacksquare$
