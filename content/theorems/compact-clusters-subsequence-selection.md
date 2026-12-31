---
name: 'Selecting a subsequence with limit in a prescribed compact set'
kind: general
concerns:
  properties: [compact, delta-set-space, sigma-discrete]
status: lean
lean: TopologyByExample.CompactRefinements.tendsto_into
---
## Statement

Let $X$ be a [$\Delta$-space](../properties/delta-set-space.md) or a
[$\sigma$-discrete space](../properties/sigma-discrete.md).
Suppose that every subsequence of $(x_n)$ has a cluster point in the
[compact](../properties/compact.md) set $Z\subseteq X$.
Some subsequence converges to a point of $Z$.

## Proof

For each subsequence take the closure of its range in $X$ and
intersect this with $Z$. These are nonempty relatively closed sets.
The hypotheses on $X$ pass to $Z$. By the
[closed refinement theorem](compact-discrete-covers-closed-refinements.md),
one of these sets has a point $z$ common to all its refinements in the
family. The corresponding subsequence converges to $z$. Otherwise it
has a further subsequence missing an open neighbourhood of $z$, and
the associated refinement misses $z$. $\blacksquare$
