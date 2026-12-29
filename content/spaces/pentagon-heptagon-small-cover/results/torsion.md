---
name: Torsion in degree one
order: 4
status: lean
lean: TopologyByExample.PolygonCover.torsion
---
## Statement

The group $H_1(X;\mathbb Z)$ has a nonzero element of finite order.

## Proof

The [free action](../cw-complex.md) of $G$ makes $K\to X$ a covering.
Since $K$ is [path connected](../path-connected.md), the endpoints of
lifts of loops give a surjection $\pi_1(X)\to G$. The target is
abelian, so the map factors through
[$H_1(X;\mathbb Z)$](../../../theorems/degree-one-hurewicz.md).
It is nontrivial since the change of signs in directions $0,1,2$
belongs to $G$.

As $X$ is a [compact](../compact.md) [CW complex](../cw-complex.md),
its integral homology groups are finitely generated. Now
[$H_1(X;\mathbb Q)=0$](rational-bounds.md), so the
[integral rank](../../../theorems/rational-integral-homology-rank.md)
is zero. Thus $H_1(X;\mathbb Z)$ is a nontrivial finite group.
$\blacksquare$
