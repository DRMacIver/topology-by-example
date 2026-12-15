---
name: An embedding in a uniquely homogeneous space preserving maps from connected metric domains
kind: general
concerns:
  properties: [uniquely-homogeneous, t1, first-countable, connected]
status: lean
lean: TopologyByExample.RigidStarTree.extension
---
## Statement

For every nonempty [$T_1$](../properties/t1.md) space $X$ there is
an embedding $i:X\to E(X)$ in a
[uniquely homogeneous](../properties/uniquely-homogeneous.md) $T_1$
space and a function $r:E(X)\to X$ with $ri=\mathrm{id}_X$.
For every continuous $f:D\to E(X)$ from a
[connected](../properties/connected.md)
[first-countable](../properties/first-countable.md) space, $rf$ is continuous.

## Proof

Use the [rigid hyperconnected extension](rigid-cylinder-block.md)
$B=K\sqcup (X\times\mathbb R)$, with centre the spare point $o\in K$.
Let $E(X)$ be the [tree of stars](rigid-star-tree.md) built from $B$.
It is uniquely homogeneous by that theorem, and it is $T_1$ since the
trace of a singleton on each star is empty or a singleton.

Embed $X$ at height zero in the cylinder of the star at the identity.
Project back to that star using $D_1$. Define $r$ by reading the
$X$-coordinate on the cylinder and choosing a fixed value in $X$ on
the core $K$. This recovers each point of $X$ on its image.

For $f$ as in the statement, $D_1 f$ is continuous. If it meets $K$,
it is [constant](rigid-cylinder-constant.md). Otherwise $rf$ is obtained
by applying the continuous coordinate projection on the cylinder.
$\blacksquare$
