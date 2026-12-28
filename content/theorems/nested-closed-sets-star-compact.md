---
name: Disjoint open sets and a closed obstruction to star-compactness
kind: general
concerns:
  properties: [star-compact]
status: lean
lean: TopologyByExample.NestedSides.not_starCompact
---
## Statement

Let $\mathcal C$ be a [chain of nested closed sets](nested-closed-sets-disjoint-bands.md)
with nonempty interiors, empty intersection and strict inclusions
into interiors. Let
$\mathcal M$ be a disjoint family of open sets, each missing some member
of $\mathcal C$. Suppose a closed set $D$ lies in $\bigcup\mathcal M$
and each member of $\mathcal C$ contains a member of $\mathcal M$
meeting $D$. Then the space is not [star-compact](../properties/star-compact.md).

## Proof

Adjoin to $\mathcal M$ all sets $X\setminus(F\cup D)$ for
$F\in\mathcal C$. This is an open cover, since points of $D$ lie
in the original family and every other point misses some $F$.

Each member of the cover misses some member of the chain.
Thus every finite selection misses a common $F\in\mathcal C$.
Choose $U\in\mathcal M$ contained in $F$ and $x\in U\cap D$.
Only $U$ contains $x$, so $x$ lies outside the star of the selection. $\blacksquare$
