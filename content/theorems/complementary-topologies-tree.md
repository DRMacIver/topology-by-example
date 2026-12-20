---
name: A tree of complementary topologies
kind: general
concerns:
  properties: [t1, discrete]
status: lean
lean: TopologyByExample.Watson.anderson
---
## Statement

Every infinite set $X$ carries a family of
[pairwise $T_1$-complementary topologies](complementary-topologies-power.md)
indexed by any prescribed set of size at most $|X|$.

## Proof

Identify $X$ with the finite words over $X\times X\times\mathbb N$.
The child $(i,j,n)x$ of a word $x$ has direction $i$ and colour
$j$. The root is uncoloured. In topology $i$, at each $x$ of
an open set require it to contain all but finitely many of the
children of direction $i$ and colour different from $i$. If $x$
has colour $i$, also require all but finitely many points without
colour $i$ outside the subtree rooted at $x$. These conditions
are preserved by unions and finite intersections and hold for
cofinite sets.

At $x$ take $x$ itself and all points without colour $i$ in the
branches through its children of direction $i$. If $x$ has colour
$i$, add all points without colour $i$ outside its subtree. This
is open. Only $x$ can have colour $i$ in the set, and a child
of an outside vertex can enter the subtree only at $x$.
The neighbourhoods for distinct directions meet only in $x$.

If a set containing $x$ is open for both $i$ and $j$, with
$i\ne j$, it contains two children of direction $j$ and colour $i$.
Outside each of their disjoint subtrees the set omits only finitely
many points without colour $i$. Hence this holds everywhere.
Interchange $i,j$ to see that the set is cofinite. Now restrict
the index set as desired. $\blacksquare$
