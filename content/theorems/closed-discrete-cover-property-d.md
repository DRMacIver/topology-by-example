---
name: 'Property D from a countable closed discrete cover'
kind: general
status: lean
lean: TopologyByExample.Forcing.PropertyDCohen.separates_of_discrete_cover
references:
  - source: van-douwen-wage-1979-small-subsets
    locator: 'Section 3.4, p. 107, implication (2′) to (1′)'
    note: 'The proof of this implication is credited to Reed.'
---
## Statement

Every [regular](../properties/regular.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space covered by countably many closed discrete sets has
[property D](property-d-pseudonormality.md).

## Proof

Let $D$ be countable, closed and discrete, and let $F$ be closed
and disjoint from $D$. By regularity cover $D$ by countably many
open sets $U_n$ whose closures miss $F$. By intersecting $F$ with
the given cover write $F=\bigcup_n F_n$, each $F_n$ closed discrete.

For each $n$ the union $D\cup F_n$ is closed discrete since the two
pieces are closed and discrete. Choose pairwise disjoint open
neighbourhoods of its points. The union $V_n$ of those about $F_n$
has closure disjoint from $D$, since every point of $D$ has its own
open neighbourhood disjoint from $V_n$.

Now the open sets
$$
\bigcup_n\left(U_n\setminus\bigcup_{k\le n}\overline{V_k}\right),
\qquad
\bigcup_n\left(V_n\setminus\bigcup_{k\le n}\overline{U_k}\right)
$$
contain $D$ and $F$ respectively. Each term on one side misses
every term of equal or smaller index on the other, so the two sets
are disjoint. $\blacksquare$
