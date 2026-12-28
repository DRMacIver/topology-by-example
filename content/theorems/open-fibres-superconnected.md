---
name: Enlarging points in a nondense open set preserves superconnectedness
kind: general
concerns:
  properties: [superconnected]
status: lean
lean: TopologyByExample.OpenFibres.superconnected
---
## Statement

Let $X$ be [superconnected](../properties/superconnected.md), $U$ an
open subset disjoint from a nonempty open set $V$, and $Y$ a nonempty
space. Write $p$ for the new point of the
[open extension](../operators/open-extension.md) $Y^{\triangledown}$. The subspace
$$Z=(U\times Y)\cup((X\setminus U)\times\{p\})\subseteq X\times Y^{\triangledown}$$
is superconnected.

## Proof

Projection from $Z$ to $X$ is open. Indeed, the surjection from
$X\times Y$ to $Z$ that replaces $y$ by $p$ off $U$ is continuous.
For the second coordinate, the inverse image of a proper open
subset $C$ of $Y^{\triangledown}$ is $U\times C$. Projecting the inverse image
of an open set of $Z$ to $X$ therefore gives an open set.

Given finitely many nonempty open sets of $Z$, project them to
$X$ and adjoin $V$ to the resulting family. A common point $x$ of
all the closures lies outside $U$, since $x\in\overline V$.
Every neighbourhood of $(x,p)$ contains the full inverse image of
a neighbourhood of $x$, as $Y^{\triangledown}$ is the only neighbourhood of $p$.
Consequently $(x,p)$ belongs to the closure of each original open set. $\blacksquare$
