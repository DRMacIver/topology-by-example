---
name: 'Each bridge over a path connected space adds a free generator to the fundamental group'
kind: general
concerns:
  properties: [path-connected, abelian-fundamental-group, finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.LineBridges.Rows.splitting
---
## Statement

Let $X$ be built by [rows of bridges](line-bridges-constant.md), indexed by
$I\times\mathbb N$, over a [path connected](../properties/path-connected.md)
Hausdorff space $Y$. At any basepoints $x\in X$ and $y\in Y$,
$$
\pi_1(X,x)\cong\pi_1(Y,y)*F(I\times\mathbb N),
$$
where $F(I\times\mathbb N)$ is the free group on the set of bridges and $*$
denotes free product.

## Proof

The old space $Y$ is open. At each bridge choose an open real
interval chart meeting the complement of $Y$ only at that
bridge. Removing the bridge leaves two disjoint open intervals.
Distinct charts meet only in $Y$. These are exactly the
[two-sided attachment hypotheses](van-kampen-two-sided-free-product.md).
The enlarged space is path connected, so the isomorphism type
is independent of the basepoint. $\blacksquare$

Neither density of the rows nor local simple connectivity of $Y$ is needed.
