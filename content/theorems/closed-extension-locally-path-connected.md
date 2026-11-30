---
name: A closed extension is locally path connected
kind: transfer
operator: closed-extension
clauses:
  - [result.locally-path-connected]
status: lean
lean: instance
---
## Statement

For every space $X$, the closed extension $X^+$ is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $x \in X^+$ and let $N$ be a neighbourhood of $x$; it contains an open set
$W \ni x$, and $W$ contains the new point $p$, as every nonempty open set does. We
show that $W$ is path connected, so that it is a path connected neighbourhood of
$x$ inside $N$. For $z \in W$, the map $\gamma : [0, 1] \to X^+$ sending every
$t < 1$ to $p$ and $1$ to $z$ is continuous: an open set containing $z$ also
contains $p$, so the preimage of an open set is $\emptyset$, $[0, 1)$ or $[0, 1]$.
Its values lie in $W$, so it is a path in $W$ from $p$ to $z$. So every point of $W$
is joined to $p$ inside $W$, and two points $y, z \in W$ are joined inside $W$ by
following a path from $y$ to $p$ (a path from $p$ to $y$ run backwards) by one from
$p$ to $z$. $\blacksquare$

By the theorem that
[locally path connected spaces are locally connected](locally-path-connected-implies-locally-connected.md),
$X^+$ is also locally connected.
