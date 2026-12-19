---
name: Compact subsets of Rothberger spaces with countable pseudocharacter
kind: general
concerns:
  properties: [rothberger, gdelta-points, compact, sigma-relatively-compact]
status: lean
lean: TopologyByExample.RothbergerCompact.countable_of_small
---
## Statement

Let $X$ be a [Rothberger](../properties/rothberger.md) space with
[$G_\delta$ points](../properties/gdelta-points.md). Suppose that
$K\subseteq X$ can be covered by finitely many members of each countable
open cover of $X$. Then $K$ is [countable](../properties/countable.md).
In particular every [compact](../properties/compact.md) subset of $X$
is countable.

## Proof

Suppose $K$ is uncountable. We construct an open cover in which
sufficiently widely separated finite selections always miss part of $K$.
A second application of the Rothberger property will produce just such
a selection covering $K$.

*Uncountable remainders.* Given an uncountable set $A\subseteq X$ and a
point $x\in X$, some open neighbourhood $V$ of $x$ leaves
$A\setminus V$ uncountable. Otherwise, writing $\{x\}$ as a countable
intersection of open neighbourhoods would express $A\setminus\{x\}$
as a countable union of countable sets. Take one such neighbourhood for
each point. Applying the Rothberger property to the same cover at every
turn gives a countable subcover.

Start with $K$. For each set $A$ obtained, keep its countable cover and
adjoin all the remainders $A\setminus V$ for members $V$ of that cover.
List the sets obtained in finitely many steps as $A_0,A_1,\ldots$, with
repetitions if needed and with $A_0=K$. All are uncountable.

*Separated indices.* For each $n$ take the common refinement of the
covers for $A_0,\ldots,A_n$ by finite intersections. Choose one member
$U_n$ of each refinement so that every point belongs to infinitely many
$U_n$. To do this, partition the indices into countably many infinite
sets and apply the Rothberger property on each separately.

For each $j\le n$ some $A_k$ lies in $A_j\setminus U_n$. Choose a
nondecreasing function $F$ with $F(n)\ge n$ bounding the finitely many
indices $k$ needed at turn $n$. Call $i<j$ *separated* if $F(i)<j$.
For a finite set of pairwise separated indices, the corresponding $U_i$
cannot cover $K$. Indeed, starting with $A_0$, process the indices in
increasing order. At index $i$ replace the current set $A_j$ by
$A_k\subseteq A_j\setminus U_i$ with $k\le F(i)$. Separation ensures
that $j\le i$ at every step. The last remainder is uncountable.

*Obtaining a separated subcover.* For each $m$ and $x\in X$, choose
$m+1$ indices $i$ with $x\in U_i$, each new index greater than $F(F(i))$
for the preceding index $i$. Let $W_m(x)$ be the intersection of these
$m+1$ open sets. Any index $t$ fails to be separated from at most one
of the chosen indices, counting equality as a failure. Indeed, a failure
at $i$ gives $i\le F(t)$ and $t\le F(i)$, so $F(t)\le F(F(i))$.

Select one $W_m(x_m)$ for each $m$ by the Rothberger property so that
they cover $X$. Finitely many cover $K$. Process these in order of
increasing $m$, replacing each $W_m(x_m)$ by one of its defining $U_i$
whose index is separated from all previously used indices. At most $m$
earlier choices each forbid at most one of the $m+1$ possibilities.
The resulting finite family covers $K$, a contradiction. $\blacksquare$
