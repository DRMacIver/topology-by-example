---
name: 'Directed subsets of nodec spaces have greatest elements'
kind: general
concerns:
  properties: [nodec, d-space]
status: lean
lean: TopologyByExample.NodecSpace.greatest
---
## Statement

Every nonempty directed subset $D$ of the
[specialisation preorder](../glossary/specialisation-preorder.md)
of a [nodec](../properties/nodec.md) space has a greatest element.

## Proof

If $D$ contains a nonclosed point $x$, then $x$ is
[maximal](nodec-nonclosed-maximal.md). For each $y\in D$ take a common
upper bound $z\in D$ of $x$ and $y$. Then $y\leq_\tau z\leq_\tau x$,
making $x$ a greatest element. Otherwise every point of $D$ is closed.
A closed point is above only itself, so directedness implies that
$D$ is a singleton. $\blacksquare$
