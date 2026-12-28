---
name: Recovering the layered order
status: lean
lean: TopologyByExample.Spaces.LayeredLines.preserves_order
---
## Statement

Every homeomorphism of the space preserves the
[original layered order](../../real-layered-space/index.md).

## Proof

Let $C(x)$ be the set of points other than $x$ belonging to every
open neighbourhood of $x$. We claim that $C(x)$ is the principal
upper set of $s(x)$, where $s$ raises a point by one level.

One inclusion follows from the [definition](../index.md). For the
other, take $y\ne x$ with $s(x)\not\leq y$. The set
$$
\{z:z\ne y,\ s(z)\not\leq y\}
$$
contains $x$ and omits $y$. Its section on the level of $y$ omits
just one point, the sections below are open right rays and the
sections above are whole lines. If $s(z)\leq w$, then
$s(z)\leq w\leq s(w)$, so membership passes from $z$ to $w$.
Thus the set is open.

Since $s$ is an order automorphism, $x\leq y$ holds exactly when
$C(y)\subseteq C(x)$. Homeomorphisms preserve these inclusions.
$\blacksquare$
