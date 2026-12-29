---
name: A clopen criterion for collectionwise Hausdorffness
kind: general
concerns:
  properties: [collectionwise-hausdorff, open-components]
status: lean
lean: TopologyByExample.collectionwiseHausdorff_of_clopen_points
---
## Statement

Suppose that each closed point of $X$ has a clopen neighbourhood base
and that the intersection of its clopen neighbourhoods is open. Then
$X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Let $D$ be closed and discrete in $X$. Each $x\in D$ is closed in
$D$, hence in $X$. Let $W_x$ be the intersection of all clopen
neighbourhoods of $x$. By hypothesis $W_x$ is open.

For distinct $x,y\in D$, choose a clopen neighbourhood $V$ of $x$
inside $X\setminus\{y\}$. Then $W_x\subseteq V$ and
$W_y\subseteq X\setminus V$. Thus the $W_x$ separate $D$.
$\blacksquare$

In particular, the intersection condition holds if $X$ has
[open components](../properties/open-components.md). The component
of a point is then clopen and lies in every clopen neighbourhood
of the point.
