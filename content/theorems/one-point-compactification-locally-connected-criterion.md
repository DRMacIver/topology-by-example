---
name: The one-point compactification of a locally connected space is locally connected if the new point has connected neighbourhoods
kind: general
status: lean
lean: TopologyByExample.locallyConnectedSpace_onePoint
concerns:
  properties: [locally-connected]
  operators: [one-point-compactification]
---
## Statement

Let $X$ be a [locally connected](../properties/locally-connected.md) space, and
suppose that the new point $\infty$ of its
[one-point compactification](../operators/one-point-compactification.md) $X^*$ has
a neighbourhood base of [connected](../properties/connected.md) sets: every
neighbourhood of $\infty$ in $X^*$ contains a connected neighbourhood of $\infty$.
Then $X^*$ is locally connected.

## Proof

We use the form of local connectedness by neighbourhood bases of connected sets.
At $\infty$ this is the hypothesis. Let $x \in X$ and let $N$ be a neighbourhood of
$x$ in $X^*$. Since $X$ is open in $X^*$ and carries its own topology as a
subspace, $N \cap X$ is a neighbourhood of $x$ in $X$, so it contains an open
connected set $U \ni x$ of $X$. Then $U$ is open in $X^*$, connected, and lies in
$N$. $\blacksquare$
