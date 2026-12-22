---
name: Introducing closed points with disjoint neighbourhoods by attaching finite chains
kind: general
concerns:
  properties: [has-closed-point, collectionwise-hausdorff, pseudonormal, connected,
    has-cut-point]
status: lean
lean: TopologyByExample.ChainAttachment.terminal
---
## Statement

Let $X$ have no [closed point](../properties/has-closed-point.md).
Make the [chain attachments](artinian-chain-attachments.md) at a
nonempty family of marks, with $m<n$. Here $X$ may be any topological
space, using the description by open sets.

The extension $Y$ has closed points and is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
but fails to be [pseudonormal](../properties/pseudonormal.md).
Every homeomorphism of $Y$ preserves $X$.

* If $m=0$ and $X$ is connected, $Y$ has a
  [cut point](../properties/has-cut-point.md).
* If $m>0$ and $X$ has no cut point, $Y$ has none.

## Proof

The closed points of $Y$ are precisely the ends $q_{i,n}$. Their
chains give pairwise disjoint open neighbourhoods. Every point of
a closed discrete subset is closed, proving collectionwise
Hausdorffness. But any neighbourhood of $q_{i,n}$ meets every open
neighbourhood of the disjoint closed set $X$ at $q_{i,m}$. The
points of $X$ are exactly those with no closed point in their closure,
so $X$ is invariant under homeomorphisms.

Suppose $X$ is connected. The extension is connected as well, since
each chain is linked to its mark by specialisation. If $m=0$, removing
$q_{i,0}$ separates the remainder of its chain from everything else.

For $m>0$ we need only consider connected $Y$, since a space with a
cut point is connected by definition. Its retract $X$ is connected.
After deleting one point, the surviving part of $X$ is connected by
hypothesis. Each remaining chain is connected and has a surviving
point among $q_{i,0},q_{i,1}$. Both specialise to the mark and to
every point of its closure. This closure contains at least two
points, one of which survives. Consequently every remaining chain
is still linked to the surviving part of $X$.
