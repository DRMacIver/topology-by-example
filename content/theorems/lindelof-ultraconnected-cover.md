---
name: Lindelöf members of a finite ultraconnected open cover
kind: general
concerns:
  properties: [lindelof, ultraconnected]
status: lean
lean: TopologyByExample.UnitCover.lindelof
---
## Statement

Suppose a [Lindelöf](../properties/lindelof.md) space $X$ is covered
by finitely many nonempty [ultraconnected](../properties/ultraconnected.md)
open sets $U_i$, no one contained in another. Then each $U_i$ is Lindelöf.

## Proof

Fix $i$. The closed set
$$
B=X\setminus\bigcup_{j\ne i}U_j
$$
lies in $U_i$. It is nonempty, for otherwise the other members would
cover $U_i$. In an ultraconnected space finitely many nonempty closed
sets have nonempty intersection, so one of those other members would
have to contain $U_i$.

Choose $p\in B$. For every $x\in U_i$, the closures of $\{x\}$ and
$\{p\}$ in $U_i$ meet at some $z$. Since $B$ is closed, $z\in B$.
Every open set containing $z$ contains $x$. Thus any family of open
sets in $U_i$ covering $B$ covers all of $U_i$.

Given an open cover of $U_i$, take a countable subfamily covering $B$,
possible since $B$ is closed in the Lindelöf space $X$. This is the
required subcover. $\blacksquare$
