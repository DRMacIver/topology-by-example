---
name: The homeomorphisms of a non-$T_0$ space with a trivial point stabilizer
kind: general
concerns:
  properties: [t0, nontrivial-point-stabilizers, finite-homeomorphism-group]
status: lean
lean: TopologyByExample.PointStabilizers.two_of_not_t0
---
## Statement

Suppose $X$ fails [$T_0$](../properties/t0.md) and some point has
[trivial stabilizer](../properties/nontrivial-point-stabilizers.md).
There are distinct topologically indistinguishable points $x,y$ such
that the only homeomorphisms of $X$ are the identity and the transposition
of $x$ and $y$.

## Proof

Let $x$ have trivial stabilizer. Interchanging two distinct topologically
indistinguishable points gives a homeomorphism, since the transposition
preserves every open set. So every such pair contains $x$. There is at
least one such pair $\{x,y\}$ since $X$ fails $T_0$. A second partner of
$x$ would be indistinguishable from $y$, giving a pair missing $x$.

Every homeomorphism therefore preserves the unique pair $\{x,y\}$.
If it fixes $x$ it is the identity. If it takes $x$ to $y$, composing it
with the transposition fixes $x$, so it is the transposition.
$\blacksquare$
