---
name: Countably pracompact
role: secondary
counted: false
lean: (TopologyByExample.CountablyPracompactSpace X)
lean_invariant: TopologyByExample.CountablyPracompactSpace.invariant
forms:
  adjective: countably pracompact
  predicate: is countably pracompact
  negation: is not countably pracompact
  plural: are countably pracompact
  plural_negation: are not countably pracompact
---
## Definition

A space $X$ is **countably pracompact** if there is a dense set $D\subseteq X$
such that every sequence in $D$ has a cluster point in $X$. A cluster point
of $(x_n)$ is a point each of whose neighbourhoods contains $x_n$ for
infinitely many indices $n$.

## Motivation

One dense set can suffice for many compactness arguments. In particular,
the cluster points need not belong to $D$. Taking $D=X$ gives the
[countably compact case](../theorems/countably-compact-implies-countably-pracompact.md).
When the [isolated points are dense](../theorems/selectively-pseudocompact-dense-isolated-points-imply-countably-pracompact.md),
they are a natural choice of $D$, since every dense set must contain them.
