---
name: Simultaneous limits in an irreducible set of a $W$-space
kind: general
concerns:
  properties: [w-space]
status: lean
lean: TopologyByExample.WSpace.simultaneous_limits
---
## Statement

Let $F$ be an irreducible subset of a [$W$-space](../properties/w-space.md).
For $a,b\in F$ there is a sequence in $F$ converging to both $a$ and
$b$ and to every one of its own terms.

## Proof

Fix winning neighbourhood strategies at all points of $F$. Play the
strategies at $a$ and $b$ simultaneously, using the same sequence of
responses $(s_n)$. At round $n$ also play the strategies at the
previously chosen $s_j$ for $j<n$. In the game at $s_j$ take all
responses through round $j$ to be $s_j$ itself, a legal choice in
every neighbourhood of $s_j$. For subsequent rounds use the common
responses.

Each of the finitely many neighbourhoods prescribed at round $n$ has
interior meeting $F$. Irreducibility gives a point $s_n$ of $F$ in
all these interiors. Thus the common sequence is a legal play at $a$
and $b$ and agrees eventually with a legal play at each $s_j$. The
strategies force all the required convergences. $\blacksquare$
