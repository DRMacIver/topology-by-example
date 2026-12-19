---
name: Compact intersections in subparacompact spaces of size $\aleph_1$ with unique sequential limits
kind: implication
hypotheses: [cardinality-aleph-one, unique-sequential-limits, subparacompact]
conclusion: coherent
status: lean
lean: TopologyByExample.CompactRemainders.coherent_of_subparacompact
---
## Statement

Every [subparacompact](../properties/subparacompact.md) space of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
with [unique sequential limits](../properties/unique-sequential-limits.md)
is [coherent](../properties/coherent.md).

## Proof

Let $A,B$ be compact subsets of such a space $X$. Each is
[sequentially compact](sequential-compact-subsets-aleph-one.md), and so
is [their intersection](sequentially-compact-intersection-unique-limits.md).
Consequently $H=\{(z,z):z\in A\cap B\}$ is countably compact, as a
continuous image of a countably compact space.

The space $X$ is $T_1$ by uniqueness of limits of constant sequences.
Each point of $(A\times B)\setminus H$ lies off the diagonal and hence
belongs to a [$G_\delta$ set missing the diagonal](subparacompact-t1-pair-gdelta.md).
Now $A\times B$ is compact and $X\times X$ has cardinality $\aleph_1$.
The [compactness criterion](aleph-one-gdelta-separated-compact.md)
applied to $H\subseteq A\times B$ shows that $H$ is compact. Projecting
onto the first coordinate gives compactness of $A\cap B$. $\blacksquare$
