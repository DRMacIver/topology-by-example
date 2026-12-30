---
name: 'A free factor from bridges over a path connected space'
kind: general
concerns:
  properties: [path-connected, abelian-fundamental-group, finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.LineBridges.Rows.splitting
---
## Statement

For a [space with rows of bridges](line-bridges-constant.md)
over a path connected space $Y$, the fundamental group of the
enlarged space is
$$
\pi_1(Y)*F(I\times\mathbb N).
$$
Thus each bridge contributes an independent free generator.
There are no density or local simple connectivity requirements.

## Proof

The old space $Y$ is open. At each bridge choose an open real
interval chart meeting the complement of $Y$ only at that
bridge. Removing the bridge leaves two disjoint open intervals.
Distinct charts meet only in $Y$. These are exactly the
[two-sided attachment hypotheses](van-kampen-two-sided-free-product.md).
The enlarged space is path connected, so the isomorphism type
is independent of the basepoint. $\blacksquare$
