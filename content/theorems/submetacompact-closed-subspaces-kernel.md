---
name: Closed discrete kernels from submetacompact refinements
kind: general
concerns:
  properties: [submetacompact, van-douwen-d-space]
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_submetacompact_cover
references:
  - {source: gruenhage-2011-d-spaces, locator: "Theorem 3.4 and Corollary 3.5", note: "Related criteria for locally D-spaces and scattered spaces."}
---
## Statement

Suppose a [submetacompact](../properties/submetacompact.md) space $X$
has an open cover $\mathcal U$ such that each closed subset of $X$
contained in some $U\in\mathcal U$ is a
[D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.
Then $X$ is a D-space.

## Proof

Fix an open neighbourhood assignment $N$. Take open covers
$\mathcal V_n$ refining $\mathcal U$ so that each point has finite
multiplicity in some $\mathcal V_n$. For a set $D$ write
$N[D]=\bigcup_{d\in D}N(d)$.

Fix $n$. For any closed $R\subseteq X$ and any natural number $m$ we
can choose a closed discrete $D\subseteq R$ such that $N[D]$ covers
every point of $R$ in at most $m$ members of $\mathcal V_n$.
We argue by induction on $m$. The empty set works for $m=0$.

Given such a choice for $m$, put $F=R\setminus N[D]$. For each
$(m+1)$-element subfamily $s$ of $\mathcal V_n$ form the closed set
$$F_s=F\setminus\bigcup(\mathcal V_n\setminus s).$$
Every point of $F$ belongs to at least $m+1$ members. Thus every
point of $F_s$ belongs to all members of $s$. In particular $F_s$
lies in some member of $\mathcal U$. Restrict the assignment to
$F_s$ and choose a closed discrete kernel there.

The family of the $F_s$ is discrete. Indeed at each point of $F$ the
intersection of any $m+1$ members containing the point meets at most
the piece indexed by those members. Outside $F$ use its complement.
Consequently the union of the kernels is closed discrete. Adding it
to $D$ proves the assertion for $m+1$.

Enumerate the pairs $(n,m)$, at each stage applying the assertion to
the closed remainder outside the assigned neighbourhoods of all earlier
choices. Each point is covered at some stage. Its covering neighbourhood
misses every later choice, so the union of all the chosen sets is
locally a finite union of closed discrete sets. It is therefore itself
closed discrete, as required. $\blacksquare$
